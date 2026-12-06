<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader_02GTGT">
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
					<td class="align-c"> Mã hồ sơ khai DAĐT: <xsl:value-of select="$tkchinh/maHoSoKhaiDuAnDauTu"/> </td>
				</tr>
				<tr>
					<td class="align-c">
						<b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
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
			<table class="ttinnnt_table">
				<tr>
					<td colspan="3">
						<b>[04] Tên người nộp thuế</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[05] Mã số thuế: </b>
						<xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[06] </b> Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[07]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/>
					</td>
					<td colspan="2">
						<b>[08]</b> Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[09] </b> Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
					</td>
					<td>
						<b>[10] </b>Fax: <xsl:value-of select="$ttkthue/NNT/faxNNT"/>
					</td>
					<td>
						<b>[11]</b> E-mail: <xsl:value-of select="$ttkthue/NNT/emailNNT"/>
					</td>
				</tr>
				<xsl:if test="not($ttkthue/DLyThue)">
					<tr>
						<td colspan="3">
							<br/>
							<b>[12] Tên đại lý thuế (nếu có): </b>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[13] Mã số thuế: </b>
						</td>
					</tr>
					<tr colspan="3">
						<td>
							<b>[14]</b> Địa chỉ: 
                        </td>
					</tr>
					<tr>
						<td>
							<b>[15]</b> Quận/Huyện: 
                        </td>
						<td colspan="2">
							<b>[16] </b>Tỉnh/Thành phố: 
                        </td>
					</tr>
					<tr>
						<td>
							<b>[17]</b> Điện thoại: 
                        </td>
						<td>
							<b>[18]</b> Fax: 
                        </td>
						<td>
							<b>[19]</b> E-mail: 
                        </td>
					</tr>
					<tr>
						<td>
							<b>[20] </b> Hợp đồng đại lý thuế: Số  
                        </td>
						<td colspan="2"> Ngày: 
                        </td>
					</tr>
				</xsl:if>
				<xsl:if test="$ttkthue/DLyThue">
					<tr>
						<td colspan="3">
							<br/>
							<b>[12] Tên đại lý thuế (nếu có): </b>
							<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[13] Mã số thuế: </b>
							<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
					<tr colspan="3">
						<td>
							<b>[14]</b> Địa chỉ: <xsl:value-of select="$ttkthue/DLyThue/dchiDLyThue"/>
						</td>
					</tr>
					<tr>
						<td>
							<b>[15]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/DLyThue/tenHuyenDLyThue"/>
						</td>
						<td colspan="2">
							<b>[16] </b>Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/DLyThue/tenTinhDLyThue"/>
						</td>
					</tr>
					<tr>
						<td>
							<b>[17]</b> Điện thoại: <xsl:value-of select="$ttkthue/DLyThue/dthoaiDLyThue"/>
						</td>
						<td>
							<b>[18]</b> Fax: <xsl:value-of select="$ttkthue/DLyThue/faxDLyThue"/>
						</td>
						<td>
							<b>[19]</b> E-mail: <xsl:value-of select="$ttkthue/DLyThue/emailDLyThue"/>
						</td>
					</tr>
					<tr>
						<td>
							<b>[20] </b> Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
						</td>
						<td colspan="2"> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
						</td>
					</tr>
				</xsl:if>
			</table>
		</div>
		<div class="giahan_div">
			<xsl:if test="$ttkthue/TKhaiThue/giaHan">
				<xsl:if test="$ttkthue/TKhaiThue/giaHan = 'true' ">
					<table>
						<tr>
							<td>[X]Gia hạn
                            </td>
						</tr>
						<tr>
							<td>Trường hợp được gia hạn: <xsl:value-of select="$tkchinh/lyDoGiaHan"/>
							</td>
						</tr>
					</table>
				</xsl:if>
				<xsl:if test="$ttkthue/TKhaiThue/giaHan = '' ">
					<table>
						<tr>
							<td>[]Gia hạn
                            </td>
						</tr>
					</table>
				</xsl:if>
			</xsl:if>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về những số liệu đã khai./... </span>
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
				
				<td width="25%">
					Họ và tên: <br/> <br/>
					Chứng chỉ hành nghề số:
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
  
	<xsl:template match="/">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 156/2013/TT-BTC ngày 6/11/2013 của Bộ Tài chính '"/>
	<xsl:variable name="ghiChuPL" select="''"/>
		 <xsl:call-template name="tkhaiHeader_02GTGT">
		<xsl:with-param name="mauTKhai" select="'02/GTGT'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	 </xsl:call-template>
		<div class="ndungtkhai_div">
		<div class="content">
		<br/>
		<div><b>Thông tin dự án đầu tư theo mã hồ sơ khai dự án</b></div>
					<table class="tkhai_table">
                            <tr>
							  <td class="align-c"><b>STT</b></td>
							  <td class="align-c"><b>Chỉ tiêu</b></td>
							  <td class="align-c"><b>Giá trị</b></td>
    					    </tr>
							<tr>
							   <td class="align-c">1</td>
							   <td class="align-l">Cơ quan thuế quản lý nơi có DAĐT</td>
							   <td class="align-l"><xsl:value-of select="$tkchinh/cqtQLyNoiCoDADT/tenCoQuanthue"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c">2</td>
							   <td class="align-l">Thông tin dự án đầu tư</td>
							   <td class="align-l"/>
							 </tr>  
							 <tr>
							   <td class="align-c">2.1</td>
							   <td class="align-l">Tên dự án</td>
							   <td class="align-l"><xsl:value-of select="$tkchinh/TTDuAnDauTu/tenDuAn"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c">2.2</td>
							   <td class="align-l">Địa chỉ thực hiện dự án</td>
							   <td class="align-l"><xsl:value-of select="$tkchinh/TTDuAnDauTu/diaChiThucHienDuAn"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c">2.3</td>
							   <td class="align-l">Tên chủ dự án đầu tư</td>
							   <td class="align-l"><xsl:value-of select="$tkchinh/TTDuAnDauTu/chuDuAnDauTu"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c">2.4</td>
							   <td class="align-l">MST chủ dự án đầu tư</td>
							   <td class="align-l"><xsl:value-of select="$tkchinh/TTDuAnDauTu/maSoThueDuAnDauTu"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c">3</td>
							   <td class="align-l">Văn bản phê duyệt DAĐT</td>
							   <td class="align-l"/>
							 </tr>  
							 <tr>
							   <td class="align-c">3.1</td>
							   <td class="align-l">Số</td>
							   <td class="align-l"><xsl:value-of select="$tkchinh/VBPheDuyetDuAnDauTu/so"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c">3.2</td>
							   <td class="align-l">Ngày</td>
							   <td class="align-l"><xsl:value-of select="ihtkk:stringDatetime($tkchinh/VBPheDuyetDuAnDauTu/ngay,'dd/mm/yyyy')"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c">3.3</td>
							   <td class="align-l">Cơ quan ban hành</td>
							   <td class="align-l"><xsl:value-of select="$tkchinh/VBPheDuyetDuAnDauTu/coQuanBanHanhPheDuyetDADT"/></td>
							 </tr>
							 <tr>
							   <td class="align-c">4</td>
							   <td class="align-l">Thông tin dự án đầu tư nhận bàn giao</td>
							   <td class="align-l"/>
							 </tr>  
							 <tr>
							   <td class="align-c">4.1</td>
							   <td class="align-l">MST nhận bàn giao</td>
							   <td class="align-l"><xsl:value-of select="$tkchinh/TTDADTNhanBanGiao/maSoThueDaBanGiao"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c">4.2</td>
							   <td class="align-l">Tên NNT nhận bàn giao</td>
							   <td class="align-l"><xsl:value-of select="$tkchinh/TTDADTNhanBanGiao/tenNNTDaBanGiao"/></td>
							 </tr>  
							  <tr>
							   <td class="align-c">4.3</td>
							   <td class="align-l">Mã hồ sơ dự án đầu tư nhận bàn giao</td>
							   <td class="align-l"><xsl:value-of select="$tkchinh/TTDADTNhanBanGiao/maHoSoDADTDaBanGiao"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c">4.4</td>
							   <td class="align-l">Tên dự án đầu tư nhận bàn giao</td>
							   <td class="align-l"><xsl:value-of select="$tkchinh/TTDADTNhanBanGiao/tenDuAnDauTuDaBanGiao"/></td>
							 </tr>  
						   </table>		

		<div class="donvitien"><i>Đơn vị tiền: đồng Việt Nam</i></div>
					<table class="tkhai_table">
                            <tr>
							  <td class="align-c"><b>STT</b></td>
							  <td class="align-c"><b>Chỉ tiêu</b></td>
							  <td class="align-c" colspan="2"><b>Giá trị HHDV (chưa có thuế GTGT)</b></td>
						   	  <td class="align-c" colspan="2"><b>Thuế GTGT</b></td>
    					    </tr>
							<tr>
							   <td class="align-c"><b>1</b></td>
							   <td colspan="3"><b>Thuế GTGT chưa được hoàn kỳ trước chuyển sang</b></td>
							   <td class="align-c"><b>[21]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct21)"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c"><b>1a</b></td>
							   <td colspan="3"><b>Thuế GTGT đầu vào của dự án đầu tư nhận bàn giao từ chủ dự án đầu tư</b></td>
							   <td class="align-c"><b>[21a]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct21a)"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c"><b>2</b></td>
							   <td colspan="5"><b>Kê khai thuế GTGT đầu vào của dự án đầu tư</b></td>
							 </tr>  
							 <tr>
							   <td class="align-c"><b>2.1</b></td>
							   <td class="align-l"><b>Hàng hoá, dịch vụ mua vào trong kỳ </b></td>
							   <td class="align-c"><b>[22]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/HHDVMuaVaoTrongKy/ct22)"/></td>
							   <td class="align-c"><b>[23]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/HHDVMuaVaoTrongKy/ct23)"/></td>
							 </tr>  							 
							 <tr>
							   <td class="align-c"><b>2.2</b></td>
							   <td colspan="5"><b>Điều chỉnh thuế GTGT của HHDV mua vào các kỳ trước</b></td>
							 </tr>  
							 <tr>
							   <td class="align-c">a</td>
							   <td class="align-l">Điều chỉnh tăng</td>
							   <td class="align-c"><b>[24]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/DieuChinhTangGTGTCacKyTruoc/ct24)"/></td>
							   <td class="align-c"><b>[25]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/DieuChinhTangGTGTCacKyTruoc/ct25)"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c">b</td>
							   <td class="align-l">Điều chỉnh giảm</td>
							   <td class="align-c"><b>[26]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/DieuChinhGiamGTGTCacKyTruoc/ct26)"/></td>
							   <td class="align-c"><b>[27]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/DieuChinhGiamGTGTCacKyTruoc/ct27)"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c"><b>3</b></td>
							   <td colspan="3"><b>Tổng số thuế GTGT đầu vào của HHDV mua vào ([28]= [23]+[25]-[27])</b></td>
							   <td class="align-c"><b>[28]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct28)"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c"><b>4</b></td>
							   <td colspan="3"><b>Thuế GTGT mua vào của dự án đầu tư (cùng tỉnh, thành phố trực thuộc trung ương) bù trừ với thuế GTGT phải nộp của hoạt động sản xuất kinh doanh cùng kỳ tính thuế</b></td>
							   <td class="align-c"><b>[28a]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct28a)"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c"><b>5</b></td>
							   <td colspan="3"><b>Thuế GTGT đầu vào chưa được hoàn đến kỳ tính thuế của dự án đầu tư ([29] = [21]+[21a]+[28]-[28a])</b></td>
							   <td class="align-c"><b>[29]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct29)"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c"><b>6</b></td>
							   <td colspan="5"><b>Thuế GTGT đề nghị hoàn </b></td>
							 </tr>  
							 <tr>
							   <td class="align-c"><b>6.1</b></td>
							   <td colspan="3"><b>Thuế GTGT đầu vào của hàng hoá nhập khẩu thuộc loại trong nước chưa sản xuất được để tạo tài sản cố định đã đề nghị hoàn </b></td>
							   <td class="align-c"><b>[30a]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct30a)"/></td>
							 </tr>
							 <tr>
							   <td class="align-c"><b>6.2</b></td>
							   <td colspan="3"><b>Thuế GTGT đầu vào còn lại của dự án đầu tư đề nghị hoàn</b></td>
							   <td class="align-c"><b>[30]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct30)"/></td>
							 </tr>  
							 							   
							 <tr>
							   <td class="align-c"><b>7</b></td>
							   <td colspan="3"><b>Thuế GTGT đầu vào của dự án đầu tư chưa được hoàn  bàn giao cho doanh nghiệp mới thành lập trong kỳ</b></td>
							   <td class="align-c"><b>[31]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct31)"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c"><b>8</b></td>
							   <td colspan="3"><b>Thuế GTGT đầu vào của dự án đầu tư chưa được hoàn chuyển kỳ sau ([32] = [29]-[30a]-[30]-[31] )</b></td>
							   <td class="align-c"><b>[32]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct32)"/></td>
							 </tr>  
						   </table>
	   </div>
       </div>	
<table style="page-break-inside: avoid;">
<tr>
<td>	   
	 <xsl:call-template name="tkhaiFooter"/>
<div class="ghichu">	 
	 <div><b> <i><u>Ghi chú:</u></i></b></div><br/>
	 <div>  <i>- GTGT: Giá trị Gia tăng</i></div>
	 <div>  <i>- HHDV: Hàng hoá dịch vụ</i></div>
</div>
<div id="sigDiv"/>
</td>
</tr>
</table>		
	</xsl:template>	
</xsl:stylesheet>