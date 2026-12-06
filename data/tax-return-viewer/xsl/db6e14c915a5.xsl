<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
		<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader_03_BDS_TNCN">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table class="ttinnnt_table">
				<tr>
					<td style="width:80%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>-------------------------
					</td>
					<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>
								<span class="mtatentkhai" style="font-size:9pt">(
                            <xsl:value-of select="$moTaBieuMau"/>
                            ) </span>
							</div>
						</div>
					</td>
				</tr>
				<tr>
					<td class="tentkhai">
						<xsl:value-of select="translate($ttkthue/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
					</td>
				</tr>
				<tr>
					<td class="mtatentkhai">
						<div style="width:80% ">
							<xsl:value-of select="$ghuchuTK"/>
						</div>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<b>[01] Kỳ tính thuế: </b>
						<xsl:if test="$kieuKy='M'"> 
							<xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/><br/>
						</xsl:if>
						<xsl:if test="$kieuKy='D'">Lần phát sinh 
							<xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/><br/>
						</xsl:if>	
					</td>	
				</tr>
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[02]</b> Lần đầu: [X] <b>[03] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[02]</b> Lần đầu: [ ] <b>[03] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>
			</table>
			<br/>
		</div>
	</xsl:template>
		<xsl:template name="tkhaiFooter_03_BDS_TNCN">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>

	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./.</span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="20%">
					Họ và tên: <br/> <br/>
					Chứng chỉ hành nghề số:
				</td>
				<td colspan="1" width="20%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ </b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="35%" style="text-align:center"/>
				</xsl:if>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c"/>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td width="35%"/>
				<td colspan="1" width="30%" class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template>    
		   
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'(Ban hành kèm theo Thông tư số 80/2021/TT-BTC ngày 29 tháng 9 năm 2021 của Bộ trưởng Bộ Tài chính)'"/>
	  <xsl:call-template name="tkhaiHeader_03_BDS_TNCN">
		<xsl:with-param name="mauTKhai" select="'03/BĐS_TNCN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
	  </xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
				<div class="align-l">
				   <p><b>I. THÔNG TIN NGƯỜI CHUYỂN NHƯỢNG, NHẬN THỪA KẾ, QUÀ TẶNG</b></p>
				   <p><b>[04]</b> Tên người nộp thuế: <xsl:value-of select="$ttkthue/NNT/tenNNT"/></p>
				   <p><b>[05]</b> Mã số thuế(nếu có): <xsl:value-of select="$ttkthue/NNT/mst"/></p>
				   <p><b>[06]</b> Số Định danh cá nhân(trường hợp cá nhân quốc tịch Việt Nam): <xsl:value-of select="$tkchinh/TTinCNhuong/soDinhDanh"/></p>
				   <p>     <b>[06.1]</b> Ngày cấp: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/TTinCNhuong/ngayCapSDD,'dd/mm/yyyy')"/>. <b>[06.2]</b> Nơi cấp: <xsl:value-of select="$tkchinh/TTinCNhuong/noiCapSDD"/></p>
				   <p><b>[07]</b> Hộ chiếu (trường hợp cá nhân không có quốc tịch Việt Nam): <xsl:value-of select="$tkchinh/TTinCNhuong/hoChieu"/></p>
				    <p>     <b>[07.1]</b> Ngày cấp: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/TTinCNhuong/ngayCapHC,'dd/mm/yyyy')"/>. <b>[07.2]</b> Nơi cấp: <xsl:value-of select="$tkchinh/TTinCNhuong/ngayCapHC"/></p>
				   <p><b>[08]</b> Địa chỉ chỗ ở hiện tại: <xsl:value-of select="$tkchinh/TTinCNhuong/diaChiHT"/></p>
				   <p><b>[09]</b> Xã/phường/đặc khu: <xsl:value-of select="$ttkthue/NNT/phuongXa"/>. <b>[10]</b> Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/></p>
					<p><b>[11]</b> Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>. <b>[12]</b> Email: <xsl:value-of select="$ttkthue/NNT/emailNNT"/></p>
					<p><b>[13]</b> Tên tổ chức, cá nhân khai thay (nếu  có): <xsl:value-of select="$tkchinh/TTinCNhuong/tenKhaiThay"/></p>
					<p><b>[14]</b> Mã số thuế (nếu có): <xsl:value-of select="$tkchinh/TTinCNhuong/mstKhaiThay"/></p>
					<p><b>[15]</b> Địa chỉ: <xsl:value-of select="$tkchinh/TTinCNhuong/diaChi_khaiThay"/></p>
					<p><b>[16]</b> Xã/phường/đặc khu: <xsl:value-of select="$tkchinh/TTinCNhuong/tenPhuong_khaiThay"/>. <b>[17]</b> Tỉnh/Thành phố: <xsl:value-of select="$tkchinh/TTinCNhuong/tenTinh_khaiThay"/></p>
					<p><b>[20]</b> Tên đại lý thuế (nếu có)</p>
				   <p><b>[21]</b> Mã số thuế(nếu có): </p>
				   <p><b>[22]</b> Địa chỉ: </p>
				    <p><b>[23]</b> Xã/phường/đặc khu:          <b>[24]</b> Tỉnh/Thành phố:</p>
					<p><b>[25]</b> Điện thoại:          <b>[26]</b> Email:</p>
				   <p><b>[27]</b> Hợp đồng đại lý thuế: <b>[28]</b> Số:          <b>[29]</b> Ngày:</p>
				   <p><b>[30]</b> Giấy tờ về quyền sử dụng đất, quyền sở hữu nhà ở và tài sản gắn liền với đất: <xsl:value-of select="$tkchinh/TTinCNhuong/GiayToSoHuu/loaiGiayTo"/></p>
				   <p><b>[30.1]</b> Số: <xsl:value-of select="$tkchinh/TTinCNhuong/GiayToSoHuu/soGiayTo"/>   <b>[30.2]</b> Do cơ quan: <xsl:value-of select="$tkchinh/TTinCNhuong/GiayToSoHuu/coQuanCap"/>   Ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/TTinCNhuong/GiayToSoHuu/ngayCap,'dd/mm/yyyy')"/></p>
				    <p><b>[31]</b> Hợp đồng mua bán nhà ở, công trình xây dựng hình thành trong tương lai ký với chủ dự án cấp 1, cấp 2 hoặc Sàn giao dịch của chủ dự án: <xsl:value-of select="$tkchinh/TTinCNhuong/HopDongMuaBan/chuDuAn"/></p>
				     <p>     <b>[31.1]</b> Số: <xsl:value-of select="$tkchinh/TTinCNhuong/HopDongMuaBan/soHopDong"/><b>[31.2]</b> Ngày:  <xsl:value-of select="ihtkk:stringDatetime($tkchinh/TTinCNhuong/HopDongMuaBan/ngayHopDong,'dd/mm/yyyy')"/></p>
					<p>     <b>[31.3]</b> Tỷ lệ góp vốn: <xsl:value-of select="$tkchinh/TTinCNhuong/HopDongMuaBan/tyLeGopVon"/></p>
					 <p><b>[32]</b> Hợp đồng chuyển nhượng trao đổi bất động sản: </p>
					 <p>     <b>[32.1]</b> Số: <xsl:value-of select="$tkchinh/TTinCNhuong/HopDongCNhuong/soHopDong"/>   <b>[32.2]</b> Nơi lập: <xsl:value-of select="$tkchinh/TTinCNhuong/HopDongCNhuong/noiLap"/>   <b>[32.3]</b> Ngày lập: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/TTinCNhuong/HopDongCNhuong/ngayHopDong,'dd/mm/yyyy')"/></p>
					  <p>     <b>[32.4]</b> Cơ quan chứng thực: <xsl:value-of select="$tkchinh/TTinCNhuong/HopDongCNhuong/coQuanCThuc"/>   <b>[32.5]</b>Ngày chứng thực: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/TTinCNhuong/HopDongCNhuong/ngayCThuc,'dd/mm/yyyy')"/></p>
					  <p>     <b>[32.6]</b> Tỷ lệ chuyển nhượng: <xsl:value-of select="$tkchinh/TTinCNhuong/HopDongCNhuong/tyLeChuyenNhuong"/></p>
					
					<p><b>II. THÔNG TIN NGƯỜI NHẬN CHUYỂN NHƯỢNG, NHẬN THỪA KẾ, QUÀ TẶNG</b></p>
					<p><b>[33]</b> Họ và tên đại diện: <xsl:value-of select="$tkchinh/TTinNhanCNhuong/hoTen"/></p>
					<p><b>[34]</b> Mã số thuế (nếu có): <xsl:value-of select="$tkchinh/TTinNhanCNhuong/mst"/></p>
					<p><b>[35]</b> Số Định danh cá nhân/Hộ chiếu (trường hợp chưa có mã số thuế): <xsl:value-of select="$tkchinh/TTinNhanCNhuong/soDinhDanh"/></p>
					<p>     <b>[35.1]</b> Ngày cấp: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/TTinNhanCNhuong/ngayCap,'dd/mm/yyyy')"/>. <b>[35.2]</b> Nơi cấp: <xsl:value-of select="$tkchinh/TTinNhanCNhuong/noiCap"/></p>
				    <p><b>[36]</b> Văn bản Phân chia di sản thừa kế, quà tặng là Bất động sản</p>
					<p>     <b>[36.1]</b> Nơi lập hồ sơ nhận thừa kế, quà tặng: <xsl:value-of select="$tkchinh/TTinNhanCNhuong/VanBanPhanChia/noiLap"/></p>
					<p>     <b>[36.2]</b> Ngày lập:  <xsl:value-of select="ihtkk:stringDatetime($tkchinh/TTinNhanCNhuong/VanBanPhanChia/ngayLap,'dd/mm/yyyy')"/></p>
					<p>     <b>[36.3]</b> Cơ quan chứng thực: <xsl:value-of select="$tkchinh/TTinNhanCNhuong/VanBanPhanChia/coQuanCThuc"/></p>
					<p>     <b>[36.4]</b> Ngày chứng thực:  <xsl:value-of select="ihtkk:stringDatetime($tkchinh/TTinNhanCNhuong/VanBanPhanChia/ngayCThuc,'dd/mm/yyyy')"/></p>
					<p><b>III. LOẠI BẤT ĐỘNG SẢN CHUYỂN NHƯỢNG, NHẬN THỪA KẾ, QUÀ TẶNG</b></p>
					 <table class="tkhai_table"> 
						<tr>
							<td width="70%" class="align-l"> <b>[37]</b> Quyền sử dụng đất và tài sản gắn liền trên đất</td>
							<td width="30%" class="align-r"> [<xsl:if test="$tkchinh/LoaiBatDongSan/quyenSD = 'true' or $tkchinh/LoaiBatDongSan/quyenSD= '1'">x</xsl:if>]</td>
						</tr>
						<tr>
							<td width="70%" class="align-l"> <b>[38]</b> Quyền sở hữu hoặc sử dụng nhà ở</td>
							<td width="30%" class="align-r"> [<xsl:if test="$tkchinh/LoaiBatDongSan/quyenSH = 'true' or $tkchinh/LoaiBatDongSan/quyenSH= '1'">x</xsl:if>]</td>
						</tr>
						<tr>
							<td width="70%" class="align-l"> <b>[39]</b> Quyền thuê đất, thuê mặt nước</td>
							<td width="30%" class="align-r"> [<xsl:if test="$tkchinh/LoaiBatDongSan/quyenThue = 'true' or $tkchinh/LoaiBatDongSan/quyenThue= '1'">x</xsl:if>]</td>
						</tr>
						<tr>
							<td width="70%" class="align-l"> <b>[40]</b> Bất động sản khác</td>
							<td width="30%" class="align-r"> [<xsl:if test="$tkchinh/LoaiBatDongSan/batDongSan = 'true' or $tkchinh/LoaiBatDongSan/batDongSan= '1'">x</xsl:if>]</td>
						</tr>
					 </table>
					<p><b>IV. ĐẶC ĐIỂM BẤT ĐỘNG SẢN CHUYỂN NHƯỢNG, NHẬN THỪA KẾ, QUÀ TẶNG</b></p>
					<p><b>[41]</b> Thông tin về đất: </p>
					<p>     <b>[41.1]</b> Thửa đất số (Số hiệu thửa đất): <xsl:value-of select="$tkchinh/DacDiemBDS/TTinDat/thuaDatSo"/>; Tờ bản đồ số (số hiệu): <xsl:value-of select="$tkchinh/DacDiemBDS/TTinDat/toBDoSo"/></p>
					
					<div style="width:100%; text-align:left">
					  <span style="margin-right: 60px;">
						<label style="cursor:default;">
						  <input type="radio" disabled="disabled" style="transform: scale(1.2); margin-left: 10px;">
							<xsl:if test="$tkchinh/DacDiemBDS/TTinDat/bdsTaiVN = 'true' or $tkchinh/DacDiemBDS/TTinDat/bdsTaiVN = '1'">
							  <xsl:attribute name="checked"> checked </xsl:attribute>
							</xsl:if>
						  </input>
						  Bất động sản tại Việt Nam
						</label>
					  </span>

					  <span>
						<label style="cursor:default;">
						  <input type="radio" disabled="disabled" style="transform: scale(1.2); margin-left: 10px;">
							<xsl:if test="$tkchinh/DacDiemBDS/TTinDat/bdsTaiNN = 'true' or $tkchinh/DacDiemBDS/TTinDat/bdsTaiNN = '1'">
							  <xsl:attribute name="checked">checked</xsl:attribute>
							</xsl:if>
						  </input>
						  Bất động sản tại Nước ngoài
						</label>
					  </span>
				</div>
					
					<p>     <b>[41.2]</b> Địa chỉ: <xsl:value-of select="$tkchinh/DacDiemBDS/TTinDat/diaChi"/></p>
					<p>     <b>[41.3]</b> Số nhà: <xsl:value-of select="$tkchinh/DacDiemBDS/TTinDat/soNha"/>       Toà nhà: <xsl:value-of select="$tkchinh/DacDiemBDS/TTinDat/toaNha"/>       Ngõ/hẻm:  <xsl:value-of select="$tkchinh/DacDiemBDS/TTinDat/ngoHem"/></p>
					<p>       Đường/phố: <xsl:value-of select="$tkchinh/DacDiemBDS/TTinDat/duongPho"/>       Thôn/xóm/ấp: <xsl:value-of select="$tkchinh/DacDiemBDS/TTinDat/thonXom"/></p>
					<p>     <b>[41.4]</b> Xã/phường/đặc khu: <xsl:value-of select="$tkchinh/DacDiemBDS/TTinDat/tenPhuong"/></p>
				    <p>     <b>[41.5]</b> Tỉnh/thành phố: <xsl:value-of select="$tkchinh/DacDiemBDS/TTinDat/tenTinh"/></p>
					<p>     <b>[41.7]</b> Loại đất, vị trí thửa đất</p>
				    <table class="tkhai_table" border="1">	
						 <tr>
							<td class="align-c"><b>STT</b></td>
							<td class="align-c"><b>Loại đất</b></td>
							<td class="align-c"><b>Vị trí</b></td>						
							<td class="align-c"><b>Diện tích</b></td>							
						</tr>
						
						<xsl:for-each select="$tkchinh/DacDiemBDS/TTinDat/CTietDat/ChiTiet">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="ten_Dat"/></td>
								<td class="align-l"><xsl:value-of select="viTri"/></td>
								<td class="align-l"><xsl:value-of select="dienTich"/></td>	
	         				</tr>
						</xsl:for-each>
				   </table>
				   <p>     <b>[41.8]</b> Hệ số (nếu có): <xsl:value-of select="$tkchinh/DacDiemBDS/TTinDat/heSo"/></p>
				   <p>     <b>[41.9]</b> Nguồn gốc đất: (Đất được nhà nước giao, cho thuê; Đất nhận chuyển nhượng; nhận thừa kế, hoặc nhận tặng, cho…): <xsl:value-of select="$tkchinh/DacDiemBDS/TTinDat/ten_NGDat"/></p>
				   <p>     <b>[41.10]</b> Giá trị đất thực tế chuyển giao (nếu có): <xsl:value-of select="$tkchinh/DacDiemBDS/TTinDat/gTriDat"/> đồng</p>
				   <p><b>[42]</b> Thông tin về nhà ở, công trình xây dựng </p>
				   <p>     <b>[42.1]</b> Nhà ở riêng lẻ:</p>
				   <p>     [42.2] Loại 1: <xsl:value-of select="$tkchinh/DacDiemBDS/TTinNha/NhaRiengLe/loai1"/>.     Cấp nhà ở <xsl:value-of select="$tkchinh/DacDiemBDS/TTinNha/NhaRiengLe/capNha_1"/>.     Diện tích sàn xây dựng: <xsl:value-of select="$tkchinh/DacDiemBDS/TTinNha/NhaRiengLe/dienTich_1"/> m2</p>
				   <p>     [42.3] Loại 2: <xsl:value-of select="$tkchinh/DacDiemBDS/TTinNha/NhaRiengLe/loai2"/>.     Cấp nhà ở <xsl:value-of select="$tkchinh/DacDiemBDS/TTinNha/NhaRiengLe/capNha_2"/>.     Diện tích sàn xây dựng: <xsl:value-of select="$tkchinh/DacDiemBDS/TTinNha/NhaRiengLe/dienTich_2"/> m2</p>
				   <p>     <b>[42.4]</b> Giá trị nhà thực tế chuyển giao (nếu có): <xsl:value-of select="$tkchinh/DacDiemBDS/TTinNha/NhaRiengLe/gTriNha"/> đồng</p>
				   <p>     <b>[42.5]</b> Nhà ở chung cư:</p>
				   <p>     [42.6] Chủ dự án: <xsl:value-of select="$tkchinh/DacDiemBDS/TTinNha/NhaChungCu/chuDuAn"/>.      [42.7] Địa chỉ dự án, công trình <xsl:value-of select="$tkchinh/DacDiemBDS/TTinNha/NhaChungCu/diaChi"/></p>
				    <p>     [42.8] Diện tích xây dựng: <xsl:value-of select="$tkchinh/DacDiemBDS/TTinNha/NhaChungCu/dienTichXD"/> m2.      [42.9] Diện tích sàn xây dựng: <xsl:value-of select="$tkchinh/DacDiemBDS/TTinNha/NhaChungCu/dienTichSan"/> m2</p>
					<p>     [42.10] Diện tích sở hữu chung: <xsl:value-of select="$tkchinh/DacDiemBDS/TTinNha/NhaChungCu/dienTichChung"/> m2.      [42.11] Diện tích sở hữu riêng: <xsl:value-of select="$tkchinh/DacDiemBDS/TTinNha/NhaChungCu/dienTichRieng"/> m2</p>
					<p>     [42.12] Kết cấu: <xsl:value-of select="$tkchinh/DacDiemBDS/TTinNha/NhaChungCu/ketCau"/>.      [42.13] Số tầng nổi: <xsl:value-of select="$tkchinh/DacDiemBDS/TTinNha/NhaChungCu/soTangNoi"/>.      [42.14] Số tầng hầm: <xsl:value-of select="$tkchinh/DacDiemBDS/TTinNha/NhaChungCu/soTangHam"/></p>
					<p>     [42.15] Năm hoàn công: <xsl:value-of select="$tkchinh/DacDiemBDS/TTinNha/NhaChungCu/namHoanCong"/></p>
					<p>     <b>[42.16]</b> Giá trị nhà thực tế chuyển giao (nếu có): <xsl:value-of select="$tkchinh/DacDiemBDS/TTinNha/NhaChungCu/gTriNha"/> đồng</p>
					<p>     <b>[42.17]</b> Nguồn gốc nhà: <xsl:value-of select="$tkchinh/DacDiemBDS/TTinNha/NhaChungCu/gTriNha"/> đồng</p>
					<table class="tkhai_table"> 
						<tr>
							<td width="30%" class="align-l">Tự xây dựng</td>
							<td width="10%" class="align-r"> [<xsl:if test="$tkchinh/DacDiemBDS/TTinNha/NhaChungCu/tuXay = 'true' or $tkchinh/DacDiemBDS/TTinNha/NhaChungCu/tuXay = '1'">x</xsl:if>]</td>
							<td width="70%" class="align-l">[42.18] Năm hoàn thành (hoặc năm bắt đầu sử dụng nhà): <xsl:value-of select="$tkchinh/DacDiemBDS/TTinNha/NhaChungCu/namHoanThanh"/></td>
						</tr>
						<tr>
							<td width="30%" class="align-l">Chuyển nhượng</td>
							<td width="10%" class="align-r"> [<xsl:if test="$tkchinh/DacDiemBDS/TTinNha/NhaChungCu/chuyenNhuong = 'true' or $tkchinh/DacDiemBDS/TTinNha/NhaChungCu/chuyenNhuong = '1'">x</xsl:if>]</td>
							<td width="70%" class="align-l">[42.19] Thời điểm làm giấy tờ chuyển giao nhà: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/DacDiemBDS/TTinNha/NhaChungCu/thoiDiemCGiao,'dd/mm/yyyy')"/></td>
						</tr>
					 </table>
				   <p>     <b>[42.20]</b> Công trình xây dựng (trừ nhà ở)</p>
				    <p>     [42.21] Chủ dự án: <xsl:value-of select="$tkchinh/DacDiemBDS/TTinNha/CongTrinhXD/chuDuAn"/>.      [42.22] Địa chỉ dự án, công trình: <xsl:value-of select="$tkchinh/DacDiemBDS/TTinNha/CongTrinhXD/diaChi"/></p>
				    <p>     [42.23] Loại công trình: <xsl:value-of select="$tkchinh/DacDiemBDS/TTinNha/CongTrinhXD/loaiCTrinh"/>.     Hạng mục công trình: <xsl:value-of select="$tkchinh/DacDiemBDS/TTinNha/CongTrinhXD/hangMuc"/>.     Cấp công trình: <xsl:value-of select="$tkchinh/DacDiemBDS/TTinNha/CongTrinhXD/capCongTrinh"/></p>
					<p>     [42.24] Diện tích xây dựng: <xsl:value-of select="$tkchinh/DacDiemBDS/TTinNha/CongTrinhXD/dienTichXD"/> m2.      [42.25] Diện tích sàn xây dựng: <xsl:value-of select="$tkchinh/DacDiemBDS/TTinNha/CongTrinhXD/dienTichSan"/> m2</p>
					<p>     [42.26] Hệ số (nếu có): <xsl:value-of select="$tkchinh/DacDiemBDS/TTinNha/CongTrinhXD/heSo"/></p>
					<p>     [42.27] Đơn giá: <xsl:value-of select="$tkchinh/DacDiemBDS/TTinNha/CongTrinhXD/donGia"/></p>
					<p>     <b>[42.28]</b> Giá trị công trình thực tế chuyển giao (nếu có): <xsl:value-of select="$tkchinh/DacDiemBDS/TTinNha/CongTrinhXD/gTriCTrinh"/> đồng</p>
					<p><b>[43]</b> Tài sản gắn liền với đất</p>
					<p>     <b>[43.1]</b> Loại tài sản gắn liền với đất: <xsl:value-of select="$tkchinh/DacDiemBDS/TaiSan/loaiTaiSan"/></p>
					<p>     <b>[43.2]</b> Giá trị tài sản gắn liền với đất thực tế chuyển giao (nếu có): <xsl:value-of select="$tkchinh/DacDiemBDS/TaiSan/gTriTaiSan"/> đồng</p>
					<p><b>V. THU NHẬP TỪ CHUYỂN NHƯỢNG BẤT ĐỘNG SẢN; TỪ NHẬN THỪA KẾ, QUÀ TẶNG LÀ BẤT ĐỘNG SẢN</b></p>
					<p><b>[44]</b> Loại thu nhập</p>
					<table class="tkhai_table"> 
						<tr>
							<td width="70%" class="align-l"> <b>[44.1]</b> Thu nhập từ chuyển nhượng bất động sản:</td>
							<td width="30%" class="align-r"> [<xsl:if test="$tkchinh/ThuNhap/thuNhapCN = 'true' or $tkchinh/ThuNhap/thuNhapCN= '1'">x</xsl:if>]</td>
						</tr>
						<tr>
							<td width="70%" class="align-l"> <b>[44.2]</b> Thu nhập từ nhận thừa kế, quà tặng</td>
							<td width="30%" class="align-r"> [<xsl:if test="$tkchinh/ThuNhap/thuNhapKT = 'true' or $tkchinh/ThuNhap/thuNhapKT= '1'">x</xsl:if>]</td>
						</tr>
					</table>
					<p><b>[45]</b> Giá trị chuyển nhượng bất động sản và tài sản khác gắn liền với đất hoặc giá trị bất động sản nhận thừa kế, quà tặng: <xsl:value-of select="$tkchinh/ThuNhap/gTriCN"/> đồng</p>
					<p><b>[46]</b> Thuế thu nhập cá nhân phát sinh đối với chuyển nhượng bất động sản ([46]=[45]x2%): <xsl:value-of select="$tkchinh/ThuNhap/thueTNCN"/> đồng</p>
					<p><b>[47]</b> Thu nhập miễn thuế: <xsl:value-of select="$tkchinh/ThuNhap/thuNhapMien"/> đồng</p>
					<p><b>[48]</b> Thuế thu nhập cá nhân được miễn ([48] = [47] x 2%): <xsl:value-of select="$tkchinh/ThuNhap/thueDuocMien"/> đồng</p>
					<p><b>[49]</b> Thuế thu nhập cá nhân phải nộp đối với chuyển nhượng bất động sản:{[49]=([46]-[48])}: <xsl:value-of select="$tkchinh/ThuNhap/thuePhaiNopCN"/> đồng</p>
					<p><b>[50]</b> Thuế thu nhập cá nhân phải nộp đối với nhận thừa kế, quà tặng là bất động sản {[50]=([45]-[47]-10.000.000) x 10%}: <xsl:value-of select="$tkchinh/ThuNhap/thuePhaiNopKT"/> đồng</p>
					<p><b>[51]</b> Số thuế phải nộp, được miễn của chủ sở hữu (chỉ khai trong trường hợp có đồng sở hữu hoặc chủ sở hữu, đồng sở hữu được miễn thuế theo quy định):</p>			
					<p style="text-align:right; margin:8px 0;"><i>Đơn vị tiền: Đồng Việt Nam</i></p>
					<table class="tkhai_table" border="1" style="border-collapse:collapse; width:100%; table-layout:fixed">
						 <thead>
							<tr class="txcenter">
							  <th width="7%">STT</th>
							  <th width="16%">Họ và tên</th>
							  <th width="16%">Mã số thuế</th>
							  <th width="14%">Tỷ lệ sở hữu (%)</th>
							  <th width="12%">Số thuế phải nộp</th>
							  <th width="12%">Số thuế được miễn</th>
							 <th style="23%">Lý do cá nhân được miễn với nhà ở, quyền sử dụng đất ở duy nhất</th>
							  <th width="16%">Lý do miễn khác</th>
							</tr>

							<tr class="txcenter">
							  <td class="align-c">[51.1]</td>
							  <td class="align-c">[51.2]</td>
							  <td class="align-c">[51.3]</td>
							  <td class="align-c">[51.4]</td>
							  <td class="align-c">[51.5]</td>
							  <td class="align-c">[51.6]</td>
							  <td class="align-c">[51.7]</td>
							  <td class="align-c">[51.8]</td>
							</tr>
						 </thead>

						  <tbody>
							<xsl:for-each select="$tkchinh/ThuNhap/CTietThue/ChiTiet">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="hoTen"/></td>
								<td class="align-l"><xsl:value-of select="mst"/></td>
								<td class="align-l"><xsl:value-of select="tyLe"/></td>	
								<td class="align-l"><xsl:value-of select="thuePhaiNop"/></td>
								<td class="align-l"><xsl:value-of select="thueDuocMien"/></td>						
								<td class="align-l">
									<input type="checkbox">
									  <xsl:if test="$tkchinh/ThuNhap/CTietThue/ChiTiet/lyDo='true' or $tkchinh/ThuNhap/CTietThue/ChiTiet/lyDo='1'">
										<xsl:attribute name="checked">checked</xsl:attribute>
									  </xsl:if>
									</input>
								</td>							
								<td class="align-l"><xsl:value-of select="lyDoKhac"/></td>
	         				</tr>
							</xsl:for-each>
						  </tbody>
						</table>												
				</div>
		</div>		
      </div>

		<xsl:call-template name="tkhaiFooter_03_BDS_TNCN">
			<xsl:with-param name="mauTKhai" select="'03/BĐS_TNCN'"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		</xsl:call-template>
	</xsl:template>		
</xsl:stylesheet>