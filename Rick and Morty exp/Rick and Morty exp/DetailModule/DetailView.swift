import SwiftUI
import Kingfisher

struct DetailView<ViewModel: DetailViewModelProtocol>: View {
    @ObservedObject var viewModel: ViewModel

    var body: some View {
            ScrollView(.vertical, showsIndicators: true) {
                VStack(spacing: 16) {
                    KFImage(URL(string: viewModel.character.imageURL))
                        .placeholder { ProgressView() }
                        .resizable()
                        .aspectRatio(1, contentMode: .fit)
                        .frame(maxWidth: .infinity)
                        .clipShape(RoundedRectangle(cornerRadius: 24))
                        .shadow(radius: 5)
                        .padding(.horizontal, 30)
                        .padding(.top, 20)
                    Text(viewModel.character.name)
                        .font(.title)
                        .fontWeight(.bold)
                        .multilineTextAlignment(.center)
                        .lineLimit(2)
                        .minimumScaleFactor(0.8)
                    Text(viewModel.character.species)
                        .font(.subheadline)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Color.gray.opacity(0.2))
                        .clipShape(Capsule())
                    if !viewModel.character.type.isEmpty {
                        Text("Type: \(viewModel.character.type)")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                    HStack(spacing: 6) {
                        Image(systemName: "globe.americas.fill")
                            .foregroundColor(.blue)
                        Text(viewModel.character.origin)
                            .font(.subheadline)
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.leading)
                    }
                    HStack(spacing: 6) {
                        Image(systemName: "mappin.and.ellipse")
                            .foregroundColor(.orange)
                        Text(viewModel.character.location)
                            .font(.subheadline)
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.leading)
                    }
                    HStack(spacing: 6) {
                        Image(systemName: genderIcon(for: viewModel.character.gender))
                            .foregroundColor(.purple)
                        Text(viewModel.character.gender)
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                    Text(viewModel.character.status)
                        .font(.headline)
                        .foregroundColor(
                            viewModel.character.status.lowercased() == "alive" ? .green :
                            viewModel.character.status.lowercased() == "dead" ? .red :
                            .gray
                        )
                    if !viewModel.character.episodeNumbers.isEmpty {
                        Text("Episodes: \(viewModel.character.episodeNumbers.map(String.init).joined(separator: ", "))")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)
                            .padding(.top, 10)
                            .padding(.horizontal)
                    }
                }
                .padding(.bottom, 30)
            }
        }
    private func genderIcon(for gender: String) -> String {
        switch gender.lowercased() {
        case "male":
            return "person.fill"
        case "female":
            return "person.fill.viewfinder"
        case "genderless":
            return "person.crop.circle.badge.exclamationmark"
        case "unknown":
            fallthrough
        default:
            return "questionmark.circle"
        }
    }
}
