<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="tkhaiHeader_PL_01_8_GTGT_TT89">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<tr>
					<td style="width:80%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>-------------------------
					</td>
					<td style="width:27% ; vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
								<xsl:value-of select="$mauTKhai"/>
							</b>
								<br/>
								<span class="mtatentkhai" style="font-size:9pt">(<xsl:value-of select="$moTaBieuMau"/>) </span>
							</div>
						</div>
					</td>
				</tr>

				<tr>
					<td class="bketitle align-c">
						<b>
							PHỤ LỤC THÔNG TIN ĐỀ NGHỊ HOÀN THUẾ GIÁ TRỊ GIA TĂNG
						</b>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<i>
							(Kèm theo Tờ khai mẫu số mẫu số <xsl:value-of select="$ttkthue/TKhaiThue/moTaBMau"/>)
						</i>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<b>[01b]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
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
			<table class="ttinnnt_table" width="100%">
				<tr>
					<td colspan="3">
						<b>[04] Tên người nộp thuế: </b><xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[05] </b>Mã số thuế: 
							<xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
							</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_01_GTGT_TT89_goi_y">
		<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>

		<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về những số liệu đã khai./... </span>
		<div class="footer_div">
			<table>
				<tr>
					<td width="25%">
						<br/>
						<b>NGƯỜI TRỰC TIẾP THỰC HIỆN <br/> DỊCH VỤ LÀM THỦ TỤC VỀ THUẾ</b>
					</td>
					<td colspan="1" width="30%"/>
					<td width="35%" class="align-c">
						<br/>
						<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
					</td>

				</tr>
				<tr>

					<td width="25%">
						Họ và tên: <br/> <br/>
						Chứng chỉ nghiệp vụ chuyên môn về thuế số:
					</td>
					<td colspan="1" width="30%">
						<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
						<br/> <br/>
						<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
					</td>
					<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
						<td width="35%" class="align-c">
							<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
							<br/>
							<i> Ký, ghi rõ họ tên, chức vụ và đóng dấu (nếu có)</i>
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
  
    <xsl:param name="nhomPl018VuotGioiHan" select="''"/>
	<xsl:template match="/">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính'"/>
		<xsl:variable name="ghiChuPL1" select="'(Kèm theo Tờ khai mẫu số 01/GTGT)'"/>
	  <!-- Phụ lục 01-8_1/GTGT TT89 -->
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/Pluc_01_8_GTGT"/>	
		<xsl:variable name="pl01_1_8" select="HSoThueDTu/HSoKhaiThue/PLuc/Pluc_01_8_1_GTGT"/>
		<xsl:call-template name="tkhaiHeader_PL_01_8_GTGT_TT89">
			<xsl:with-param name="mauTKhai" select="'01-8/GTGT'"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			<xsl:with-param name="tenPL" select="'PHỤ LỤC THÔNG TIN ĐỀ NGHỊ HOÀN THUẾ GIÁ TRỊ GIA TĂNG'"/>
			<xsl:with-param name="ghiChuPL1" select="'(Kèm theo Tờ khai mẫu số 01/GTGT)'"/>
		</xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
				<div class="align-l"><b>1. Thông tin đề nghị hoàn</b></div>
                    <table class="tkhai_table">
						<tr>
							<td class="align-c" rowspan="2"><b>STT</b></td>
							<td class="align-c" colspan="2"><b>Kỳ đề nghị hoàn thuế</b></td>
							<td class="align-c" rowspan="2"><b>Trường hợp đề nghị hoàn thuế</b></td>
							<td class="align-c" rowspan="2"><b>Số tiền đề nghị hoàn</b></td>
							<td class="align-c" rowspan="2"><b>Ghi chú</b></td>
						</tr>
						<tr>
							<td class="align-c"><b>Từ kỳ</b></td>
							<td class="align-c"><b>Đến kỳ</b></td>
						</tr>
						<tr>
							<td class="align-c"><b>(1)</b></td>
							<td class="align-c"><b>(2)</b></td>
							<td class="align-c"><b>(3)</b></td>
							<td class="align-c"><b>(4)</b></td>
							<td class="align-c"><b>(5)</b></td>
							<td class="align-c"><b>(6)</b></td>
						</tr>						
						<xsl:for-each select="$pl01_1_8/TTinDNHT/CTietTTinDNHT">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td class="align-l"><xsl:value-of select="ct2_TuKy_KyKeKhai"/></td>
							  <td class="align-l"><xsl:value-of select="ct3_DenKy_KyKeKhai"/></td>
							  <td class="align-l"><xsl:value-of select="ct4_ten"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
							  <td class="align-l"><xsl:value-of select="ct6"/></td>
							</tr>
						</xsl:for-each>	
					</table>
				<div class="align-l"><b>2. Thông tin về hóa đơn, chứng từ hàng hóa, dịch vụ mua vào đề nghị hoàn:</b></div>
				<div class="align-l"><b><i>2.1 Thông tin hóa đơn mua vào</i></b></div>
					<table class="tkhai_table">
						<tr>
							<td class="align-c" rowspan="2"><b>STT</b></td>
							<td class="align-c" rowspan="2"><b>Loại hóa đơn</b></td>
							<td class="align-c" colspan="4"><b>Hoá đơn</b></td>
							<td class="align-c" rowspan="2"><b>Tên người bán</b></td>
							<td class="align-c" rowspan="2"><b>Mã số thuế người bán</b></td>
							<td class="align-c" rowspan="2"><b>Giá trị HHDV mua vào chưa có thuế GTGT</b></td>
							<td class="align-c" rowspan="2"><b>Thuế suất(%)</b></td>
							<td class="align-c" rowspan="2"><b>Tiền thuế GTGT</b></td>
							<td class="align-c" rowspan="2"><b>Ghi chú</b></td>
							<td class="align-c" rowspan="2"><b>Trạng thái hóa đơn</b></td>
							<td class="align-c" rowspan="2"><b>Lý do bổ sung hóa đơn</b></td>
							<td class="align-c" rowspan="2"><b>Hồ sơ giải trình đính kèm (nếu có)</b></td>
						</tr>
						<tr>
							<td class="align-c"><b>Mẫu số</b></td>
							<td class="align-c"><b>Ký hiệu</b></td>
							<td class="align-c"><b>Số</b></td>
							<td class="align-c"><b>Ngày, tháng, năm ký hóa đơn</b></td>
						</tr>
						<tr>
							<td class="align-c"><b>(1)</b></td>
							<td class="align-c"><b>(2)</b></td>
							<td class="align-c"><b>(3)</b></td>
							<td class="align-c"><b>(4)</b></td>
							<td class="align-c"><b>(5)</b></td>
							<td class="align-c"><b>(6)</b></td>
							<td class="align-c"><b>(7)</b></td>
							<td class="align-c"><b>(8)</b></td>
							<td class="align-c"><b>(9)</b></td>
							<td class="align-c"><b>(10)</b></td>
							<td class="align-c"><b>(11)</b></td>
							<td class="align-c"><b>(12)</b></td>
							<td class="align-c"><b>(13)</b></td>
							<td class="align-c"><b>(14)</b></td>
							<td class="align-c"><b>(15)</b></td>
						</tr>	
						<tr>
							<td class="align-c"><b/></td>
							<td class="align-l" colspan="14"><b>1. Hóa đơn có ngày lập thuộc kỳ đề nghị hoàn</b></td>
						</tr>
						<xsl:variable name="hoaDonTrongKy" select="$pl01_1_8/HoaDonChungTu/HDCoNgayLap/CTietHDCoNgayLap"/>
						<xsl:choose>
							<xsl:when test="contains($nhomPl018VuotGioiHan, '|HDDT_TRONG_KY|')">
								<tr><td colspan="15"><b>NNT xem trên chức năng ứng dụng để được hỗ trợ với dữ liệu lớn.</b></td></tr>
							</xsl:when>
							<xsl:otherwise>
								<xsl:for-each select="$hoaDonTrongKy">
											<xsl:variable name="currentRows" select="position()"/>
									<tr>
									  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
									  <td class="align-l"><xsl:value-of select="tenLoaiHoaDon"/></td>
									  <td class="align-l"><xsl:value-of select="(tenMauSo[normalize-space(.) != ''] | maMauSo[not(../tenMauSo[normalize-space(.) != ''])])[1]"/></td>
									  <td class="align-r"><xsl:value-of select="kyHieu"/></td>
									  <td class="align-r"><xsl:value-of select="so"/></td>
									  <td class="align-l"><xsl:value-of select="ihtkk:stringDatetime(ngayThangNam,'dd/mm/yyyy')"/></td>
									  <td class="align-l"><xsl:value-of select="tenNguoiBan"/></td>
									  <td class="align-r"><xsl:value-of select="mstNguoiBan"/></td>
									  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(giaTriHHDV)"/></td>
									  <td class="align-r"><xsl:value-of select="thueSuat"/></td>
									  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(tienThueGTGT)"/></td>
									  <td class="align-l"><xsl:value-of select="ghiChu"/></td>
									  <td class="align-l"><xsl:value-of select="tenTrangThaiHD"/></td>
									  <td class="align-l"><xsl:value-of select="tenLyDoBs"/></td>
									  <td class="align-l"><xsl:value-of select="hoSoGiaiTrinh"/></td>
									</tr>
								</xsl:for-each>
							</xsl:otherwise>
						</xsl:choose>
						<tr>
							<td class="align-c"><b/></td>
							<td class="align-l" colspan="14"><b>2. Hóa đơn có ngày lập không thuộc kỳ đề nghị hoàn</b></td>
						</tr>
						<xsl:variable name="hoaDonNgoaiKy" select="$pl01_1_8/HoaDonChungTu/HDCoNlKhongThuocKy/CTietHDCoNlKhongThuocKy"/>
						<xsl:choose>
							<xsl:when test="contains($nhomPl018VuotGioiHan, '|HDDT_NGOAI_KY|')">
								<tr><td colspan="15"><b>NNT xem trên chức năng ứng dụng để được hỗ trợ với dữ liệu lớn.</b></td></tr>
							</xsl:when>
							<xsl:otherwise>
								<xsl:for-each select="$hoaDonNgoaiKy">
											<xsl:variable name="currentRows" select="position()"/>
									<tr>
									  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
									  <td class="align-l"><xsl:value-of select="tenLoaiHoaDon"/></td>
									  <td class="align-l"><xsl:value-of select="(tenMauSo[normalize-space(.) != ''] | maMauSo[not(../tenMauSo[normalize-space(.) != ''])])[1]"/></td>
									  <td class="align-r"><xsl:value-of select="kyHieu"/></td>
									  <td class="align-r"><xsl:value-of select="so"/></td>
									  <td class="align-l"><xsl:value-of select="ihtkk:stringDatetime(ngayThangNam,'dd/mm/yyyy')"/></td>
									  <td class="align-l"><xsl:value-of select="tenNguoiBan"/></td>
									  <td class="align-r"><xsl:value-of select="mstNguoiBan"/></td>
									  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(giaTriHHDV)"/></td>
									  <td class="align-r"><xsl:value-of select="thueSuat"/></td>
									  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(tienThueGTGT)"/></td>
									  <td class="align-l"><xsl:value-of select="ghiChu"/></td>
									  <td class="align-l"><xsl:value-of select="tenTrangThaiHD"/></td>
									  <td class="align-l"><xsl:value-of select="tenLyDoBs"/></td>
									  <td class="align-l"><xsl:value-of select="hoSoGiaiTrinh"/></td>
									</tr>
								</xsl:for-each>
							</xsl:otherwise>
						</xsl:choose>
						<tr>
							<td class="align-l" colspan="10"><b>Tổng cộng</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/HoaDonChungTu/tongCt11)"/></td>
							<td class="align-c"/>
							<td class="align-c"/>
							<td class="align-c"/>
							<td class="align-c"/>
						</tr>
					</table>
				<div class="align-l"><b>2.2 Thông tin về hóa đơn, chứng từ hàng hóa, dịch vụ mua vào đề nghị hoàn:</b></div>
				<table class="tkhai_table">
						<tr>
							<td class="align-c" rowspan="2"><b>STT</b></td>
							<td class="align-c" colspan="4"><b>Chứng từ nộp thuế</b></td>
							<td class="align-c" rowspan="2"><b>MST bên Việt Nam nộp thay nhà thầu (Nếu có)</b></td>
							<td class="align-c" rowspan="2"><b>Chương</b></td>
							<td class="align-c" rowspan="2"><b>Tiểu mục</b></td>
							<td class="align-c" rowspan="2"><b>Tiền thuế GTGT</b></td>
						</tr>
						<tr>
							<td class="align-c"><b>Mẫu số</b></td>
							<td class="align-c"><b>Ký hiệu</b></td>
							<td class="align-c"><b>Số</b></td>
							<td class="align-c"><b>Ngày, tháng, năm ký hóa đơn</b></td>
						</tr>
						<tr>
							<td class="align-c"><b>(1)</b></td>
							<td class="align-c"><b>(2)</b></td>
							<td class="align-c"><b>(3)</b></td>
							<td class="align-c"><b>(4)</b></td>
							<td class="align-c"><b>(5)</b></td>
							<td class="align-c"><b>(6)</b></td>
							<td class="align-c"><b>(7)</b></td>
							<td class="align-c"><b>(8)</b></td>
							<td class="align-c"><b>(9)</b></td>
						</tr>	
						<tr>
							<td class="align-l" colspan="9">1. Thông tin nộp thuế của CQT</td>
						</tr>
						<xsl:for-each select="$pl01_1_8/HoaDonChungTu/ChungTuNopCQT/CTietChungTuNopCQT">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td class="align-l"><xsl:value-of select="(tenMauSo[normalize-space(.) != ''] | maMauSo[not(../tenMauSo[normalize-space(.) != ''])])[1]"/></td>
							  <td class="align-l"><xsl:value-of select="kyHieu"/></td>
							  <td class="align-r"><xsl:value-of select="so"/></td>
							  <td class="align-l"><xsl:value-of select="ihtkk:stringDatetime(ngayThangNam,'dd/mm/yyyy')"/></td>
							  <td class="align-l"><xsl:value-of select="mstNopThay"/></td>
							  <td class="align-r"><xsl:value-of select="(tenChuong[normalize-space(.) != ''] | maChuong[not(../tenChuong[normalize-space(.) != ''])])[1]"/></td>
							  <td class="align-r"><xsl:value-of select="(tenTieuMuc[normalize-space(.) != ''] | maTieuMuc[not(../tenTieuMuc[normalize-space(.) != ''])])[1]"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(tienThueGTGT)"/></td>
							</tr>
						</xsl:for-each>	
						<tr>
							<td class="align-l" colspan="9">2. Thông tin nộp thuế của cơ quan Hải quan</td>
						</tr>
						<xsl:for-each select="$pl01_1_8/HoaDonChungTu/ChungTuNopHaiQuan/CTietChungTuNopHaiQuan">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td class="align-l"><xsl:value-of select="(tenMauSo[normalize-space(.) != ''] | maMauSo[not(../tenMauSo[normalize-space(.) != ''])])[1]"/></td>
							  <td class="align-l"><xsl:value-of select="kyHieu"/></td>
							  <td class="align-r"><xsl:value-of select="so"/></td>
							  <td class="align-l"><xsl:value-of select="ihtkk:stringDatetime(ngayThangNam,'dd/mm/yyyy')"/></td>
							  <td class="align-l"><xsl:value-of select="mstNopThay"/></td>
							  <td class="align-r"><xsl:value-of select="(tenChuong[normalize-space(.) != ''] | maChuong[not(../tenChuong[normalize-space(.) != ''])])[1]"/></td>
							  <td class="align-r"><xsl:value-of select="(tenTieuMuc[normalize-space(.) != ''] | maTieuMuc[not(../tenTieuMuc[normalize-space(.) != ''])])[1]"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(tienThueGTGT)"/></td>
							</tr>
						</xsl:for-each>	
						<tr>
							<td class="align-l" colspan="8"><b>Tổng cộng</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/HoaDonChungTu/tongCt9)"/></td>
						</tr>
					</table>

				<div class="align-l"><b>2.3 Danh sách tờ khai hải quan đã thông quan</b></div>
					<div class="align-l"><xsl:choose><xsl:when test="$pl01_1_8/DsToKhaiHQ/nntKhongCoTKHQ ='true'">[x]</xsl:when><xsl:otherwise>[]</xsl:otherwise></xsl:choose> NNT thuộc trường hợp không có tờ khai hải quan</div>
					<div class="align-l">- Thông tin chung xuất khẩu:</div>
					<div class="align-l">+ Loại hình xuất khẩu:  <xsl:for-each select="$pl01_1_8/DsToKhaiHQ/DsLoaiHinhXK/CTietDsLoaiHinhXK/tenLoaiHinhXK[normalize-space(.) != '']"><xsl:if test="position() &gt; 1">, </xsl:if><xsl:value-of select="."/></xsl:for-each></div>
					<div class="align-l">+ Ngành nghề xuất khẩu: <xsl:for-each select="$pl01_1_8/DsToKhaiHQ/DsNganhNgheXK/CTietDsNganhNgheXK/tenNganhNgheXK[normalize-space(.) != '']"><xsl:if test="position() &gt; 1">, </xsl:if><xsl:value-of select="."/></xsl:for-each></div>
					<div class="align-l">+ Điều kiện về xuất khẩu tại địa bàn hoạt động của hải quan:</div>
					<div class="align-l"><xsl:choose><xsl:when test="$pl01_1_8/DsToKhaiHQ/xuatKhauDBHQ ='true'">[x]</xsl:when><xsl:otherwise>[]</xsl:otherwise></xsl:choose> Xuất khẩu tại địa bàn hoạt động của hải quan</div>
					<div class="align-l"><xsl:choose><xsl:when test="$pl01_1_8/DsToKhaiHQ/khongXuatKhauDBHQ ='true'">[x]</xsl:when><xsl:otherwise>[]</xsl:otherwise></xsl:choose> Không xuất khẩu tại địa bàn hoạt động của hải quan.</div>
					<div class="align-l">+ Cửa khẩu xuất khẩu: <xsl:for-each select="$pl01_1_8/DsToKhaiHQ/DsCuaKhauXK/CTietDsCuaKhauXK/tenCuaKhauXK[normalize-space(.) != '']"><xsl:if test="position() &gt; 1">, </xsl:if><xsl:value-of select="."/></xsl:for-each></div>
					<div class="align-l">+ Hàng hoá, dịch vụ xuất khẩu: <xsl:for-each select="$pl01_1_8/DsToKhaiHQ/DsHHDichVuXk/CTietDsHHDichVuXk/tenHHDichVuXk[normalize-space(.) != '']"><xsl:if test="position() &gt; 1">, </xsl:if><xsl:value-of select="."/></xsl:for-each></div>
					<div class="align-l">+ Nước nhập khẩu hàng hoá dịch vụ: <xsl:for-each select="$pl01_1_8/DsToKhaiHQ/DsQuocGiaNK/CTietDsQuocGiaNK/tenQuocGiaNK[normalize-space(.) != '']"><xsl:if test="position() &gt; 1">, </xsl:if><xsl:value-of select="."/></xsl:for-each></div>
					<div class="align-l">+ Địa điểm xếp hàng: <xsl:for-each select="$pl01_1_8/DsToKhaiHQ/DsDiaDiemXH/CTietDsDiaDiemXH/tenDiaDiemXH[normalize-space(.) != '']"><xsl:if test="position() &gt; 1">, </xsl:if><xsl:value-of select="."/></xsl:for-each></div>
					<div class="align-l">- Thông tin chi tiết tờ khai hải quan đã thông quan:</div>
					<table class="tkhai_table">
						<tr>
							<td class="align-c"><b>STT</b></td>
							<td class="align-c"><b>Mã loại hình</b></td>
							<td class="align-c"><b>Tờ khai số</b></td>
							<td class="align-c"><b>Ngày đăng ký</b></td>
							<td class="align-c"><b>Nước nhập khẩu</b></td>
							<td class="align-c"><b>Loại tiền</b></td>
							<td class="align-c"><b>Trị giá Ngoại tệ</b></td>
							<td class="align-c"><b>Tỷ giá</b></td>
							<td class="align-c"><b>Trị giá Đồng Việt Nam</b></td>
							<td class="align-c"><b>Ghi chú</b></td>
						</tr>

						<tr>
							<td class="align-c"><b>(1)</b></td>
							<td class="align-c"><b>(2)</b></td>
							<td class="align-c"><b>(3)</b></td>
							<td class="align-c"><b>(4)</b></td>
							<td class="align-c"><b>(5)</b></td>
							<td class="align-c"><b>(6)</b></td>
							<td class="align-c"><b>(7)</b></td>
							<td class="align-c"><b>(8)</b></td>
							<td class="align-c"><b>(9)</b></td>
							<td class="align-c"><b>(10)</b></td>
						</tr>	
						<xsl:variable name="toKhaiHaiQuan" select="$pl01_1_8/DsToKhaiHQ/DSToKhaiTQ/CTietDSToKhaiTQ"/>
						<xsl:choose>
							<xsl:when test="contains($nhomPl018VuotGioiHan, '|HUB|')">
								<tr><td colspan="10"><b>NNT xem trên chức năng ứng dụng để được hỗ trợ với dữ liệu lớn.</b></td></tr>
							</xsl:when>
							<xsl:otherwise>
								<xsl:for-each select="$toKhaiHaiQuan">
											<xsl:variable name="currentRows" select="position()"/>
									<tr>
									  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
									  <td class="align-l"><xsl:value-of select="(ct2_ten[normalize-space(.) != ''] | ct2_ma[not(../ct2_ten[normalize-space(.) != ''])])[1]"/></td>
									  <td class="align-l"><xsl:value-of select="ct3"/></td>
									  <td class="align-r"><xsl:value-of select="ihtkk:stringDatetime(ct4,'dd/mm/yyyy')"/></td>
									  <td class="align-r"><xsl:value-of select="(ct5_ten[normalize-space(.) != ''] | ct5_ma[not(../ct5_ten[normalize-space(.) != ''])])[1]"/></td>
									  <td class="align-l"><xsl:value-of select="(ct6_ten[normalize-space(.) != ''] | ct6_ma[not(../ct6_ten[normalize-space(.) != ''])])[1]"/></td>
									  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7)"/></td>
									  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct8)"/></td>
									  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct9)"/></td>
									  <td class="align-l"><xsl:value-of select="ct10"/></td>
									</tr>
								</xsl:for-each>
							</xsl:otherwise>
						</xsl:choose>
					</table>
				<div class="align-l"><b>3. Thông tin xác định số thuế giá trị gia tăng đủ điều kiện hoàn đối với hàng hóa, dịch vụ xuất khẩu:</b></div>
					<div class="align-l">- Về phân bổ thuế GTGT đầu vào trong trường hợp có sản xuất kinh doanh mặt hàng chịu thuế và không chịu thuế:</div>
					<div class="align-l"><xsl:choose><xsl:when test="$pl01_1_8/TTXacDinhHoan/htRiengGtgtHdsx ='true'">[x]</xsl:when><xsl:otherwise>[]</xsl:otherwise></xsl:choose> Hạch toán riêng được thuế GTGT đầu vào của hoạt động sản xuất kinh doanh mặt hàng chịu thuế</div>
					<div class="align-l"><xsl:choose><xsl:when test="$pl01_1_8/TTXacDinhHoan/khongHtRiengGtgtHdsx ='true'">[x]</xsl:when><xsl:otherwise>[]</xsl:otherwise></xsl:choose> Không hạch toán riêng được thuế GTGT đầu vào của hoạt động sản xuất kinh doanh mặt hàng chịu thuế</div>
					<div class="align-l">- Về phân bổ thuế GTGT đầu vào trong trường hợp vừa sản xuất kinh doanh nội địa vừa có hoạt động xuất khẩu:</div>
					<div class="align-l"><xsl:choose><xsl:when test="$pl01_1_8/TTXacDinhHoan/htRiengGtgtXK ='true'">[x]</xsl:when><xsl:otherwise>[]</xsl:otherwise></xsl:choose> Hạch toán riêng được thuế GTGT đầu vào của hàng hóa, dịch vụ xuất khẩu</div>
					<div class="align-l"><xsl:choose><xsl:when test="$pl01_1_8/TTXacDinhHoan/khongHtRiengGtgtXK ='true'">[x]</xsl:when><xsl:otherwise>[]</xsl:otherwise></xsl:choose> Không hạch toán riêng được thuế GTGT đầu vào của hàng hóa, dịch vụ xuất khẩu</div>
					<table class="tkhai_table">
						<tr>
							<td class="align-c"><b>STT</b></td>
							<td class="align-c"><b>Tên chỉ tiêu</b></td>
							<td class="align-c"><b>Số tiền hệ thống gợi ý</b></td>
							<td class="align-c"><b>Số NNT kê khai</b></td>
							<td class="align-c"><b>Ghi chú</b></td>
						</tr>
						<tr>
							<td class="align-c"><b>(1)</b></td>
							<td class="align-c"><b>(2)</b></td>
							<td class="align-c"><b>(3)</b></td>
							<td class="align-c"><b>(4)</b></td>
							<td class="align-c"><b>(5)</b></td>
						</tr>
						<tr>
							<td class="align-c">1</td>
							<td class="align-l">Doanh thu của hàng hóa, dịch vụ xuất khẩu trong kỳ hoàn thuế</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/DTHangHoaDVTK_1/ct3)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/DTHangHoaDVTK_1/ct4)"/></td>
							<td class="align-l"><xsl:value-of select="$pl01_1_8/TTXacDinhHoan/DTHangHoaDVTK_1/ct5"/></td>
						</tr>
						<tr>
							<td class="align-c">1.1</td>
							<td class="align-l">Doanh thu của hàng hóa, dịch vụ xuất khẩu phân bổ trong kỳ hoàn thuế (1.1) = (1) – (1.2) – (1.3)</td>
							<td class="align-l"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/DTHangHoaDVPBTK_1_1/ct4)"/></td>
							<td class="align-l"/>
						</tr>
						<tr>
							<td class="align-c">1.2</td>
							<td class="align-l">Doanh thu của hàng hóa nhập khẩu sau đó xuất khẩu sang nước khác</td>
							<td class="align-l"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/DTHangHoaXK_1_2/ct4)"/></td>
							<td class="align-l"/>
						</tr>
						<tr>
							<td class="align-c">1.3</td>
							<td class="align-l">Doanh thu của hàng hóa, dịch vụ xuất khẩu không đủ điều kiện áp dụng thuế suất 0%</td>
							<td class="align-l"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/DTHangHoaXKKhongDuDK_1_3/ct4)"/></td>
							<td class="align-l"/>
						</tr>
						<tr>
							<td class="align-c">2</td>
							<td class="align-l">Tổng doanh thu của hàng hóa, dịch vụ chịu thuế giá trị gia tăng trong kỳ hoàn thuế</td>
							<td class="align-l"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/TongDTHHDV_2/ct4)"/></td>
							<td class="align-l"/>
						</tr>
						<tr>
							<td class="align-c">3</td>
							<td class="align-l">Tỷ trọng doanh thu xuất khẩu/Tổng doanh thu chịu thuế (3) = (1.1) / (2)</td>
							<td class="align-l"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/TyTrongDT_3/ct4)"/></td>
							<td class="align-c"/>
						</tr>
						<tr>
							<td class="align-c">4</td>
							<td class="align-l">Thuế giá trị gia tăng đầu vào chưa khấu trừ hết kỳ trước chuyển sang sử dụng đồng thời cho hàng hóa, dịch vụ xuất khẩu và tiêu thụ nội địa không hạch toán riêng được (4) = (4.1) – (4.2) – (4.3) – (4.4) – (4.5)</td>
							<td class="align-l"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGT_4/ct4)"/></td>
							<td class="align-l"/>
						</tr>
						<tr>
							<td class="align-c">4.1</td>
							<td class="align-l">Thuế giá trị gia tăng đầu vào chưa khấu trừ hết kỳ trước chuyển sang của kỳ tính thuế đầu tiên thuộc kỳ hoàn thuế</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTChuaKT_4_1/ct3)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTChuaKT_4_1/ct4)"/></td>
							<td class="align-c"/>
						</tr>
						<tr>
							<td class="align-c">4.2</td>
							<td class="align-l">Thuế giá trị gia tăng đầu vào chưa khấu trừ hết kỳ trước chuyển sang của hàng hóa, dịch vụ tiêu thụ nội địa hạch toán riêng được</td>
							<td class="align-r"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTChuaKT_4_2/ct4)"/></td>
							<td class="align-r"/>
						</tr>
						<tr>
							<td class="align-c">4.3</td>
							<td class="align-l">Thuế giá trị gia tăng đầu vào chưa khấu trừ hết kỳ trước chuyển sang của hàng hóa nhập khẩu sau đó xuất khẩu sang nước khác hạch toán riêng được</td>
							<td class="align-r"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTChuaKT_4_3/ct4)"/></td>
							<td class="align-r"/>
						</tr>
						<tr>
							<td class="align-c">4.4</td>
							<td class="align-l">Thuế giá trị gia tăng đầu vào chưa khấu trừ hết kỳ trước chuyển sang của hàng hóa, dịch vụ xuất khẩu hạch toán riêng được</td>
							<td class="align-r"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTChuaKT_4_4/ct4)"/></td>
							<td class="align-r"/>
						</tr>
						<tr>
							<td class="align-c">4.5</td>
							<td class="align-l">Thuế giá trị gia tăng đầu vào chưa khấu trừ hết kỳ trước chuyển sang của hàng hóa, dịch vụ xuất khẩu không đủ điều kiện áp dụng thuế suất 0%</td>
							<td class="align-r"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTChuaKT_4_5/ct4)"/></td>
							<td class="align-r"/>
						</tr>
						<tr>
							<td class="align-c">5</td>
							<td class="align-l">Thuế giá trị gia tăng đầu vào được khấu trừ trong kỳ hoàn thuế sử dụng đồng thời cho hàng hóa, dịch vụ xuất khẩu và tiêu thụ nội địa không hạch toán riêng được (5) = (5.1) –(5.2) – (5.3) – (5.4) – (5.5)</td>
							<td class="align-r"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTDuocKT_5/ct4)"/></td>
							<td class="align-r"/>
						</tr>
						<tr>
							<td class="align-c">5.1</td>
							<td class="align-l">Thuế giá trị gia tăng đầu vào được khấu trừ trong kỳ hoàn thuế</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTDuocKT_5_1/ct3)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTDuocKT_5_1/ct4)"/></td>
							<td class="align-r"/>
						</tr>
						<tr>
							<td class="align-c">5.2</td>
							<td class="align-l">Thuế giá trị gia tăng đầu vào được khấu trừ của hàng hóa, dịch vụ tiêu thụ nội địa hạch toán riêng được</td>
							<td class="align-r"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTDuocKT_5_2/ct4)"/></td>
							<td class="align-r"/>
						</tr>
						<tr>
							<td class="align-c">5.3</td>
							<td class="align-l">Thuế giá trị gia tăng đầu vào được khấu trừ của hàng hóa nhập khẩu sau đó xuất khẩu sang nước khác hạch toán riêng được</td>
							<td class="align-r"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTDuocKT_5_3/ct4)"/></td>
							<td class="align-r"/>
						</tr>
						<tr>
							<td class="align-c">5.4</td>
							<td class="align-l">Thuế giá trị gia tăng đầu vào được khấu trừ của hàng hóa, dịch vụ xuất khẩu hạch toán riêng được</td>
							<td class="align-r"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTDuocKT_5_4/ct4)"/></td>
							<td class="align-r"/>
						</tr>
						<tr>
							<td class="align-c">5.5</td>
							<td class="align-l">Thuế giá trị gia tăng đầu vào của hàng hóa, dịch vụ xuất khẩu không đủ điều kiện áp dụng thuế suất 0%</td>
							<td class="align-r"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTDuocKT_5_5/ct4)"/></td>
							<td class="align-r"/>
						</tr>
						<tr>
							<td class="align-c">6</td>
							<td class="align-l">Điều chỉnh tăng, giảm số thuế giá trị gia tăng khấu trừ của các kỳ trước kỳ hoàn thuế sử dụng đồng thời cho hàng hóa, dịch vụ xuất khẩu và tiêu thụ nội địa không hạch toán riêng được (6) = (6a) – (6b)</td>
							<td class="align-r"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/DcTangGiam_6/ct4)"/></td>
							<td class="align-r"/>
						</tr>
						<tr>
							<td class="align-c">6a</td>
							<td class="align-l">Điều chỉnh tăng số thuế giá trị gia tăng khấu trừ của các kỳ trước kỳ hoàn thuế sử dụng đồng thời cho hàng hóa, dịch vụ xuất khẩu và tiêu thụ nội địa không hạch toán riêng được (6a) = (6.1) – (6.1.1) – (6.1.2) – (6.1.3) – (6.1.4)</td>
							<td class="align-r"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/DcTangGiam_6a/ct4)"/></td>
							<td class="align-r"/>
						</tr>
						<tr>
							<td class="align-c">6.1</td>
							<td class="align-l">Điều chỉnh tăng số thuế giá trị gia tăng khấu trừ của các kỳ trước kỳ hoàn thuế</td>
							<td class="align-r"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/DcTangGiam_6_1/ct4)"/></td>
							<td class="align-r"/>
						</tr>
						<tr>
							<td class="align-c">6.1.2</td>
							<td class="align-l">Điều chỉnh tăng số thuế giá trị gia tăng khấu trừ của các kỳ trước kỳ hoàn thuế của hàng hóa nhập khẩu sau đó xuất khẩu sang nước khác hạch toán riêng được</td>
							<td class="align-r"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/DcTangGiam_6_1_2/ct4)"/></td>
							<td class="align-r"/>
						</tr>
						<tr>
							<td class="align-c">6.1.3</td>
							<td class="align-l">Điều chỉnh tăng số thuế giá trị gia tăng khấu trừ của các kỳ trước kỳ hoàn thuế của hàng hóa, dịch vụ xuất khẩu hạch toán riêng được</td>
							<td class="align-r"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/DcTangGiam_6_1_3/ct4)"/></td>
							<td class="align-r"/>
						</tr>
						<tr>
							<td class="align-c">6.1.4</td>
							<td class="align-l"><b>Điều chỉnh tăng số thuế giá trị gia tăng khấu trừ của các kỳ trước kỳ hoàn thuế của hàng hóa, dịch vụ xuất khẩu không đủ điều kiện áp dụng thuế suất 0%</b></td>
							<td class="align-r"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/DcTangGiam_6_1_4/ct4)"/></td>
							<td class="align-r"/>
						</tr>
						<tr>
							<td class="align-c">6b</td>
							<td class="align-l">Điều chỉnh giảm số thuế giá trị gia tăng khấu trừ của các kỳ trước kỳ hoàn thuế sử dụng đồng thời cho hàng hóa, dịch vụ xuất khẩu và tiêu thụ nội địa không hạch toán riêng được (6b) = (6.2) – (6.2.1) – (6.2.2) – (6.2.3) – (6.2.4)</td>
							<td class="align-r"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/DcTangGiam_6b/ct4)"/></td>
							<td class="align-r"/>
						</tr>
						<tr>
							<td class="align-c">6.2</td>
							<td class="align-l">Điều chỉnh giảm số thuế giá trị gia tăng khấu trừ của các kỳ trước kỳ hoàn thuế</td>
							<td class="align-r"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/DcTangGiam_6_2/ct4)"/></td>
							<td class="align-r"/>
						</tr>
						<tr>
							<td class="align-c">6.2.1</td>
							<td class="align-l">Điều chỉnh giảm số thuế giá trị gia tăng khấu trừ của các kỳ trước kỳ hoàn thuế của hàng hóa, dịch vụ tiêu thụ nội địa hạch toán riêng được</td>
							<td class="align-r"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/DcTangGiam_6_2_1/ct4)"/></td>
							<td class="align-r"/>
						</tr>
						<tr>
							<td class="align-c">6.2.2</td>
							<td class="align-l">Điều chỉnh giảm số thuế giá trị gia tăng khấu trừ của các kỳ trước kỳ hoàn thuế của hàng hóa nhập khẩu sau đó xuất khẩu sang nước khác hạch toán riêng được</td>
							<td class="align-r"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/DcTangGiam_6_2_2/ct4)"/></td>
							<td class="align-r"/>
						</tr>
						<tr>
							<td class="align-c">6.2.3</td>
							<td class="align-l">Điều chỉnh giảm số thuế giá trị gia tăng khấu trừ của các kỳ trước kỳ hoàn thuế của hàng hóa, dịch vụ xuất khẩu hạch toán riêng được</td>
							<td class="align-r"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/DcTangGiam_6_2_3/ct4)"/></td>
							<td class="align-r"/>
						</tr>
						<tr>
							<td class="align-c">6.2.4</td>
							<td class="align-l">Điều chỉnh giảm số thuế giá trị gia tăng khấu trừ của các kỳ trước kỳ hoàn thuế của hàng hóa, dịch vụ xuất khẩu không đủ điều kiện áp dụng thuế suất 0%</td>
							<td class="align-r"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/DcTangGiam_6_2_4/ct4)"/></td>
							<td class="align-r"/>
						</tr>
						<tr>
							<td class="align-c">7</td>
							<td class="align-l">Thuế giá trị gia tăng nhận bàn giao được khấu trừ trong kỳ (phục vụ cho hàng hóa, dịch vụ xuất khẩu)</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTDuocKT_7/ct3)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTDuocKT_7/ct4)"/></td>
							<td class="align-r"/>
						</tr>
						<tr>
							<td class="align-c">8</td>
							<td class="align-l">Tổng số thuế giá trị gia tăng đầu vào lũy kế sử dụng đồng thời cho hàng hóa, dịch vụ xuất khẩu và tiêu thụ nội địa không hạch toán riêng được (8) = (4) + (5) + (6) + (7)</td>
							<td class="align-r"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/TongSoThueGTGT_8/ct4)"/></td>
							<td class="align-r"/>
						</tr>
						<tr>
							<td class="align-c">9</td>
							<td class="align-l">Số thuế giá trị gia tăng đầu vào của hàng hoá, dịch vụ xuất khẩu (9) = (8)*(3) + (4.4) + (5.4) + (6.1.3) – (6.2.3)</td>
							<td class="align-r"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/SoThueGTGT_9/ct4)"/></td>
							<td class="align-r"/>
						</tr>
						<tr>
							<td class="align-c">10</td>
							<td class="align-l">Thuế giá trị gia tăng đầu ra của hàng hóa, dịch vụ tiêu thụ nội địa</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTNoiDia_10/ct3)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTNoiDia_10/ct4)"/></td>
							<td class="align-r"/>
						</tr>
						<tr>
							<td class="align-c">11</td>
							<td class="align-l">Số thuế giá trị gia tăng đầu vào của hàng hóa, dịch vụ tiêu thụ nội địa (11) = (8) -(8)*(3) + (4.2) + (4.3) + (4.5) + (5.2) + (5.3) + (5.5) + (6.1.1) – (6.2.1)</td>
							<td class="align-r"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTNoiDia_11/ct4)"/></td>
							<td class="align-r"/>
						</tr>
						<tr>
							<td class="align-c">12</td>
							<td class="align-l">Số thuế giá trị gia tăng phải nộp của hàng hóa, dịch vụ tiêu thụ nội địa (12) = (10) – (11)</td>
							<td class="align-r"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTNoiDia_12/ct4)"/></td>
							<td class="align-r"/>
						</tr>
						<tr>
							<td class="align-c">13</td>
							<td class="align-l">Số thuế giá trị gia tăng đầu vào của hàng hóa, dịch vụ xuất khẩu sau khi bù trừ với số thuế giá trị gia tăng phải nộp của hàng hóa, dịch vụ tiêu thụ nội địa</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTNoiDia_13/ct3)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTNoiDia_13/ct4)"/></td>
							<td class="align-r"/>
						</tr>
						<tr>
							<td class="align-c">13.1</td>
							<td class="align-l">Trường hợp số thuế giá trị gia tăng phải nộp của hàng hóa, dịch vụ tiêu thụ nội địa phát sinh âm ((12) nhỏ hơn hoặc bằng 0) thì số thuế giá trị gia tăng đầu vào của hàng hóa, dịch vụ xuất khẩu được xem xét hoàn thuế bằng số thuế giá trị gia tăng đầu vào của hàng hoá, dịch vụ xuất khẩu tại chỉ tiêu (9)</td>
							<td class="align-r"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTNoiDia_13_1/ct4)"/></td>
							<td class="align-r"/>
						</tr>
						<tr>
							<td class="align-c">13.2</td>
							<td class="align-l">Trường hợp số thuế giá trị gia tăng phải nộp của hàng hóa, dịch vụ tiêu thụ nội địa phát sinh dương ((12) &gt;0) thì số thuế giá trị gia tăng đầu vào của hàng hóa, dịch vụ xuất khẩu được xem xét hoàn thuế bằng số thuế giá trị gia tăng đầu vào của hàng hoá, dịch vụ xuất khẩu trừ đi số thuế giá trị gia tăng phải nộp của hàng hóa, dịch vụ tiêu thụ nội địa (13.2) = (9) – (12)</td>
							<td class="align-r"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTNoiDia_13_2/ct4)"/></td>
							<td class="align-r"/>
						</tr>
						<tr>
							<td class="align-c">14</td>
							<td class="align-l">10% doanh thu của hàng hóa, dịch vụ xuất khẩu trong kỳ hoàn thuế (14) =10% * (1.1)</td>
							<td class="align-r"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/DoanhThuHH_14/ct4)"/></td>
							<td class="align-r"/>
						</tr>
						<tr>
							<td class="align-c">15</td>
							<td class="align-l">Số thuế giá trị gia tăng đầu vào của hàng hoá, dịch vụ xuất khẩu được hoàn thuế (số nhỏ nhất của (13.1) hoặc (13.2) hoặc (14)</td>
							<td class="align-r"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/SoThueGTGT_15/ct4)"/></td>
							<td class="align-r"/>
						</tr>
					</table>
				<div class="align-l">- Thông tin kê điều chỉnh tăng, giảm thuế giá trị gia tăng còn được khấu trừ của các kỳ trước (nếu có):</div>
				<div class="align-l">+ Danh sách các tờ khai có điều chỉnh tăng/giảm trong kỳ hoàn:</div>
				<table class="tkhai_table">
						<tr>
							<td class="align-c"><b>Kỳ thuế</b></td>
							<td class="align-c"><b>Mã giao dịch điện tử</b></td>
							<td class="align-c"><b>Lần bổ sung</b></td>
							<td class="align-c"><b>Số thuế Điều chỉnh giảm [37]</b></td>
							<td class="align-c"><b>Số thuế Điều chỉnh tăng [38]</b></td>
							<td class="align-c"><b>Lý do điều chỉnh</b></td>
						</tr>

						<tr>
							<td class="align-c"><b>(1)</b></td>
							<td class="align-c"><b>(2)</b></td>
							<td class="align-c"><b>(3)</b></td>
							<td class="align-c"><b>(4)</b></td>
							<td class="align-c"><b>(5)</b></td>
							<td class="align-c"><b>(6)</b></td>
						</tr>	
						<xsl:for-each select="$pl01_1_8/TTXacDinhHoan/DsTKTangGiam/CTietDsTKTangGiam">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="ct1"/></td>
							  <td class="align-l"><xsl:value-of select="ct2"/></td>
							  <td class="align-l"><xsl:value-of select="ct3"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct4)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
							  <td class="align-l"><xsl:value-of select="ct6"/></td>
							</tr>
						</xsl:for-each>	
						<tr>
							<td class="align-l" colspan="3"><b>Tổng cộng</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/tong_ct4_TKTangGiam)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/tong_ct5_TKTangGiam)"/></td>
							<td class="align-r"/>
						</tr>
					</table>
				<div class="align-l">+ Danh sách các tờ khai có kê khai bổ sung trong kỳ hoàn:</div>
				<table class="tkhai_table">
						<tr>
							<td class="align-c"><b>Kỳ thuế</b></td>
							<td class="align-c"><b>Mã giao dịch điện tử</b></td>
							<td class="align-c"><b>Lần bổ sung</b></td>
							<td class="align-c"><b>Ngày CQT tiếp nhận tờ khai</b></td>
							<td class="align-c"><b>Tăng/Giảm thuế giá trị gia tăng còn phải nộp trong kỳ [40]</b></td>
							<td class="align-c"><b>Tăng/giảm thuế giá trị gia tăng còn được khấu trừ chuyển kỳ sau [43]</b></td>
							<td class="align-c"><b>Ghi chú</b></td>
						</tr>
						<tr>
							<td class="align-c"><b>(1)</b></td>
							<td class="align-c"><b>(2)</b></td>
							<td class="align-c"><b>(3)</b></td>
							<td class="align-c"><b>(4)</b></td>
							<td class="align-c"><b>(5)</b></td>
							<td class="align-c"><b>(6)</b></td>
							<td class="align-c"><b>(7)</b></td>
						</tr>	
						<xsl:for-each select="$pl01_1_8/TTXacDinhHoan/DsTKCoBS/CTietDsTKCoBS">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="ct1"/></td>
							  <td class="align-l"><xsl:value-of select="ct2"/></td>
							  <td class="align-l"><xsl:value-of select="ct3"/></td>
							  <td class="align-l"><xsl:value-of select="ihtkk:stringDatetime(ct4,'dd/mm/yyyy')"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct6)"/></td>
							  <td class="align-l"><xsl:value-of select="ct7"/></td>
							</tr>
						</xsl:for-each>	
						<tr>
							<td class="align-l"><b>Tổng cộng</b></td>
							<td class="align-r"/>
							<td class="align-r"/>
							<td class="align-r"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/tong_ct5_TKCoBS)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/tong_ct6_TKCoBS)"/></td>
							<td class="align-r"/>
						</tr>
					</table>
				<div class="align-l"><b>4. Hình thức đề nghị hoàn trả:</b></div>
				<div class="align-l"><b><i>a) Bù trừ cho khoản phải nộp NSNN:</i></b></div>
				<table class="tkhai_table">
						<tr>
							<td class="align-c"><b>STT</b></td>
							<td class="align-c"><b>Mã số thuế</b></td>
							<td class="align-c"><b>Mã định danh khoản phải nộp (nếu có)</b></td>
							<td class="align-c"><b>Cơ quan quản lý
thu</b></td>
							<td class="align-c"><b>Địa bàn hành chính</b></td>
							<td class="align-c"><b>Tiểu mục</b></td>
							<td class="align-c"><b>Kỳ thuế</b></td>
							<td class="align-c"><b>Số tiền đề nghị bù trừ (VNĐ)</b></td>
							<td class="align-c"><b>Số tiền bù trừ với số thuế phát sinh của kỳ tính thuế tiếp theo</b></td>
							<td class="align-c"><b>Ghi chú</b></td>
						</tr>
						<tr>
							<td class="align-c"><b>(1)</b></td>
							<td class="align-c"><b>(2)</b></td>
							<td class="align-c"><b>(3)</b></td>
							<td class="align-c"><b>(4)</b></td>
							<td class="align-c"><b>(5)</b></td>
							<td class="align-c"><b>(6)</b></td>
							<td class="align-c"><b>(7)</b></td>
							<td class="align-c"><b>(8)</b></td>
							<td class="align-c"><b>(9)</b></td>
						</tr>	
						<xsl:for-each select="$pl01_1_8/HThucDNHT/BuTruChoKhoanPNop/CTietBuTru">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="ct1"/></td>
							  <td class="align-l"><xsl:value-of select="ct2_mst"/></td>
							  <td class="align-l"><xsl:value-of select="ct3"/></td>
							  <td class="align-l"><xsl:value-of select="ct4_ten"/></td>
							  <td class="align-l"><xsl:value-of select="ct4a"/></td>
							  <td class="align-l"><xsl:value-of select="(ct5_ten[normalize-space(.) != ''] | ct5_ma[not(../ct5_ten[normalize-space(.) != ''])])[1]"/></td>
							  <td class="align-c"><xsl:value-of select="ct6_KyKeKhai"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct8)"/></td>
							  <td class="align-l"><xsl:value-of select="ct9"/></td>
							</tr>
						</xsl:for-each>	
						<tr>
							<td class="align-l"><b>Tổng cộng</b></td>
							<td class="align-r"/>
							<td class="align-r"/>
							<td class="align-r"/>
							<td class="align-r"/>
							<td class="align-r"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/HThucDNHT/BuTruChoKhoanPNop/tongCot7)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/HThucDNHT/BuTruChoKhoanPNop/tongCot8)"/></td>
							<td class="align-r"/>
						</tr>
					</table>
				<div class="align-l"><i>b) Hoàn trả trực tiếp: </i> <xsl:value-of select="ihtkk:formatNumber($pl01_1_8/HThucDNHT/HoanTraTrucTiep/HinhThucHoanTra/soTienHoan)"/> đồng.</div>
				<div class="align-l"><i>Hình thức hoàn trả: </i></div>
				<div class="align-l">Tên chủ tài khoản: <xsl:value-of select="$pl01_1_8/HThucDNHT/HoanTraTrucTiep/HinhThucHoanTra/tenChuTaiKhoan"/></div>
				<div class="align-l">Tài khoản số: <xsl:value-of select="$pl01_1_8/HThucDNHT/HoanTraTrucTiep/HinhThucHoanTra/taiKhoanSo"/></div>
				<div class="align-l">Tại Ngân hàng (KBNN): <xsl:value-of select="$pl01_1_8/HThucDNHT/HoanTraTrucTiep/HinhThucHoanTra/taiNganHang_ten"/></div>
			</div>

		</div>
		<table style="page-break-inside: avoid;width:100%">
			<tr>
				<td>		  
					<div class="ghichu">   
						<xsl:call-template name="tkhaiFooter_01_GTGT_TT89_goi_y"/>
					</div>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>			
	</xsl:template>		
</xsl:stylesheet>