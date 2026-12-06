<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThueDTu/TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="TBaoThueDTu/DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠ'"/><xsl:template name="BieuNguDatNuoc">
        <xsl:param name="mauTKhai_"/>
        <xsl:param name="moTaBieuMau_"/>
        <xsl:param name="ttkthue_"/>
        <xsl:param name="ghuchuTK_"/>
        <xsl:param name="mauTBao"/>
        
        <tr>
            <td style="width:80%;text-align:center">	
                <b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
                <br/>-------------------------
            </td>
            <td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
                <div class="bieu_mau_div">
                    <div>Mẫu số: <b>
                            <xsl:value-of select="$mauTKhai_"/>
                        </b>
                        <br/>
                        <span class="mtatentkhai" style="font-size:9pt">(
                            <xsl:value-of select="$moTaBieuMau_"/>
                            ) </span>
                    </div>
                </div>	
            </td>
			 
        </tr> 
        <tr>
            <td class="tentkhai">
                <xsl:value-of select="translate($ttkthue_/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
            </td>
        </tr>
        <tr>
            <td class="mtatentkhai">
                <div style="width:80% ">
                    <xsl:value-of select="$ghuchuTK_"/>
                </div>
            </td><td/>					
        </tr>
    </xsl:template><xsl:template name="tkhaiHeader-02TNDN">
        <xsl:param name="mauTKhai"/>
        <xsl:param name="moTaBieuMau"/>
        <xsl:param name="ghuchuTK"/>
        
	
        <div class="header_div">			
            <table class="tb_header">						
                 <xsl:call-template name="BieuNguDatNuoc">
                    <xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
                    <xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
                    <xsl:with-param name="ttkthue_" select="$ttkthue"/>
                    <xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
                </xsl:call-template>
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
                <tr/>
                <tr>
                    <td class="align-c">       
                        [<xsl:if test="$tkchinh/dnQuiMoVuaVaNho = 'true' "> x </xsl:if>]  Doanh nghiệp có quy mô vừa và nhỏ
                    </td>
                </tr>
                <tr>
                    <td>
                        <br/>
                        <table class="ttinnnt_table">
                            <tr>
                                <td colspan="3">
                                    <br/>
                                    <b>1. Bên chuyển nhượng:</b>
                                </td>
                                <tr/>
                            </tr>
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
                            <tr>
                                <td colspan="3">
                                    <br/>
                                    <b>2. Bên nhận chuyển nhượng: </b>
                                </td>
                            </tr>
                            <tr/>
                            <tr>
                                <td colspan="3">
                                    <b>[12]</b> Tên tổ chức/cá nhân nhận chuyển nhượng:
                                    <xsl:value-of select="$tkchinh/ThongTinChuyenNhuong/ct12"/>
                                </td>
                            </tr>
                            <tr>
                                <td colspan="3">
                                    <b>[13]</b> Mã số thuế (đối với doanh nghiệp) hoặc số chứng minh nhân dân (đối với cá nhân):  
                                    <xsl:value-of select="$tkchinh/ThongTinChuyenNhuong/ct13"/>
                                </td>
                            </tr>
                            <tr>
                                <td colspan="3">
                                    <b>[14]</b> Địa chỉ: 
                                    <xsl:value-of select="$tkchinh/ThongTinChuyenNhuong/ct14"/>
                                </td>
                            </tr>
									
                            <tr>
                                <td colspan="3">
                                    <b>[15]</b> Hợp đồng chuyển nhượng bất động sản:  Số:
                                    <xsl:value-of select="$tkchinh/ThongTinChuyenNhuong/CT15/soHD"/>
                                    Ngày: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ThongTinChuyenNhuong/CT15/ngayHD,'dd/mm/yyyy')"/>
				
                                    có công chứng hoặc chứng thực tại UBND phường (xã)  xác nhận ngày 
                                    <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ThongTinChuyenNhuong/CT15/ngayXN,'dd/mm/yyyy')"/>
                                    (nếu có).		
											 
                                    <!--											có công chứng hoặc chứng thực tại UBND phường (xã)  xác nhận ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ThongTinChuyenNhuong/CT15/ngayXN,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ThongTinChuyenNhuong/CT15/ngayXN,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ThongTinChuyenNhuong/CT15/ngayXN,'yyyy')"/>-->
                                    (nếu có).											
											 									
                                </td>
                            </tr>
                            <xsl:if test="$ttkthue/DLyThue">	
                                <tr>
                                    <td colspan="3">
                                        <br/>
                                        <b>[16] Tên đại lý thuế (nếu có): </b>
                                        <xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="3">
                                        <b>[17] Mã số thuế: </b>
                                        <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
                                    </td>
                                </tr>
                                <tr colspan="3">
                                    <td>
                                        <b>[18]</b> Địa chỉ: <xsl:value-of select="$ttkthue/DLyThue/dchiDLyThue"/>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[19]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/DLyThue/tenHuyenDLyThue"/>
                                    </td>
                                    <td colspan="2">
                                        <b>[20] </b>Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/DLyThue/tenTinhDLyThue"/>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[21]</b> Điện thoại: <xsl:value-of select="$ttkthue/DLyThue/dthoaiDLyThue"/>
                                    </td>
                                    <td>
                                        <b>[22]</b> Fax: <xsl:value-of select="$ttkthue/DLyThue/faxDLyThue"/>
                                    </td>
                                    <td>
                                        <b>[23]</b> E-mail: <xsl:value-of select="$ttkthue/DLyThue/emailDLyThue"/>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[24] </b> Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
                                    </td>
                                    <td colspan="2"> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
                                    </td>
                                </tr>
                            </xsl:if>
                            <xsl:if test="not($ttkthue/DLyThue)">
                                <tr>
                                    <td colspan="3">
                                        <br/>
                                        <b>[16] Tên đại lý thuế (nếu có): </b>
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="3">
                                        <b>[17] Mã số thuế: </b>
                                    </td>
                                </tr>
                                <tr colspan="3">
                                    <td>
                                        <b>[18]</b> Địa chỉ: 
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[19]</b> Quận/Huyện: 
                                    </td>
                                    <td colspan="2">
                                        <b>[20] </b>Tỉnh/Thành phố: 
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[21]</b> Điện thoại: 
                                    </td>
                                    <td>
                                        <b>[22]</b> Fax:
                                    </td>
                                    <td>
                                        <b>[23]</b> E-mail:
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[24] </b> Hợp đồng đại lý thuế: Số  
                                    </td>
                                    <td colspan="2"> Ngày:
                                    </td>
                                </tr>
                            </xsl:if>
                        </table>
                    </td>
                </tr>
            </table>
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
	<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 156/2013/TT-BTC  ngày 6/11/2013 của  Bộ Tài chính'"/>
	<xsl:variable name="ghiChuPL" select="''"/>
		 <xsl:call-template name="tkhaiHeader-02TNDN">
		<xsl:with-param name="mauTKhai" select="'02/TNDN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="'(Dùng cho doanh nghiệp kê khai thuế  thu nhập doanh nghiệp từ chuyển nhượng bất động sản theo từng lần phát sinh; kê khai theo quý đối với doanh nghiệp phát sinh thường xuyên hoạt động bất động sản)'"/>
	  </xsl:call-template>
		<div class="ndungtkhai_div">
		 <div class="content">
		 <div class="align-c"><i>(Trường hợp doanh nghiệp có nhiều hợp đồng chuyển nhượng thì lập bảng kê chi tiết về mục 2. Bên nhận chuyển nhượng kèm theo)</i></div>
		   <div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
					<table class="tkhai_table">
						 <tr>
						   <td class="align-c"><b>STT</b></td>
						   <td class="align-c"><b>Chỉ tiêu</b></td>
						   <td class="align-c"><b>Mã chỉ tiêu</b></td>
						   <td class="align-c"><b>Số tiền</b></td>
						 </tr>
						 <tr>
						   <td class="align-c">(1)</td>
						   <td class="align-c">(2)</td>
						   <td class="align-c">(3)</td>
						   <td class="align-c">(4)</td>
						 </tr>
						 <tr>
						   <td class="align-c"><b>I</b></td>
						   <td class="align-l"><b>Đối với hình thức kê khai khi bàn giao bất động sản</b></td>
						   <td/>
						   <td/>
						 </tr>  
						 <tr>
						   <td class="align-c">1</td>
						   <td class="align-l">Doanh thu từ hoạt động chuyển nhượng bất động sản</td>
						   <td class="align-c">[25]</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiKhiBanGiaoBDS/ct25)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">2</td>
						   <td class="align-l">Chi phí từ hoạt động chuyển nhượng bất động sản</td>
						   <td class="align-c">[26]</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiKhiBanGiaoBDS/ct26)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">2.1</td>
						   <td class="align-l">- Giá vốn của đất chuyển nhượng</td>
						   <td class="align-c">[27]</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiKhiBanGiaoBDS/ct27)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">2.2</td>
						   <td class="align-l">- Chi phí đền bù thiệt hại về đất</td>
						   <td class="align-c">[28]</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiKhiBanGiaoBDS/ct28)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">2.3</td>
						   <td class="align-l">- Chi phí đền bù thiệt hại về hoa màu</td>
						   <td class="align-c">[29]</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiKhiBanGiaoBDS/ct29)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">2.4</td>
						   <td class="align-l">- Chi phí cải tạo san lấp mặt bằng</td>
						   <td class="align-c">[30]</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiKhiBanGiaoBDS/ct30)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">2.5</td>
						   <td class="align-l">- Chi phí đầu tư xây dựng kết cấu hạ tầng</td>
						   <td class="align-c">[31]</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiKhiBanGiaoBDS/ct31)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">2.6</td>
						   <td class="align-l">- Chi phí khác</td>
						   <td class="align-c">[32]</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiKhiBanGiaoBDS/ct32)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">3</td>
						   <td class="align-l">Thu nhập từ hoạt động chuyển nhượng bất động sản ([33]=[25]-[26])</td>
						   <td class="align-c">[33]</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiKhiBanGiaoBDS/ct33)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">4</td>
						   <td class="align-l">Số lỗ từ hoạt động chuyển nhượng bất động sản được chuyển kỳ này</td>
						   <td class="align-c">[34]</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiKhiBanGiaoBDS/ct34)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">5</td>
						   <td class="align-l">Thu nhập tính thuế TNDN từ hoạt động chuyển nhượng bất động sản ([35]=[33]-[34])</td>
						   <td class="align-c">[35]</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiKhiBanGiaoBDS/ct35)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">6</td>
						   <td class="align-l">Thuế suất thuế TNDN  (22%)</td>
						   <td class="align-c">[36]</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiKhiBanGiaoBDS/ct36)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">7</td>
						   <td class="align-l">Thuế TNDN phải nộp ([37]=[35] x [36])</td>
						   <td class="align-c">[37]</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiKhiBanGiaoBDS/ct37)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">7.1</td>
						   <td class="align-l">Thuế TNDN đã kê khai theo tiến độ</td>
						   <td class="align-c">[38]</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiKhiBanGiaoBDS/ct38)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">7.2</td>
						   <td class="align-l">Thuế TNDN bổ sung kê khai kỳ này ([39] = [37] - [38])</td>
						   <td class="align-c">[39]</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiKhiBanGiaoBDS/ct39)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c"><b>II</b></td>
						   <td class="align-l"><b>Đối với hình thức kê khai thu tiền theo tiến độ</b></td>
						   <td/>
						   <td/>
						 </tr>  
						 <tr>
						   <td class="align-c">8</td>
						   <td class="align-l">Doanh thu thu tiền theo tiến độ từ hoạt động chuyển nhượng bất động sản</td>
						   <td class="align-c">[40]</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiThuTienTheoTienDo/ct40)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">9</td>
						   <td class="align-l">Chi phí từ hoạt động chuyển nhượng bất động sản theo tiến độ thu tiền</td>
						   <td class="align-c">[41]</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiThuTienTheoTienDo/ct41)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">10</td>
						   <td class="align-l">Thuế suất thuế TNDN ( 22%) </td>
						   <td class="align-c">[42]</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiThuTienTheoTienDo/ct42)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">11</td>
						   <td class="align-l">Tỷ lệ nộp thuế TNDN trên doanh thu theo tiến độ thu tiền (1%)</td>
						   <td class="align-c">[43]</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiThuTienTheoTienDo/ct43)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">12</td>
						   <td class="align-l"><b>Thuế TNDN tạm nộp:</b>
						   <br/> - Nếu người nộp thuế nộp theo mức thuế suất thuế TNDN: [44] = ([40] -[41])x [42]
						   <br/>- Nếu người nộp thuế nộp theo tỷ lệ nộp thuế TNDN trên doanh thu: [44] = [40] x [43]</td>
						   <td class="align-c" rowspan="3">[44]</td>
						   <td class="align-r" rowspan="3"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiThuTienTheoTienDo/ct44)"/></td>
						 </tr>  
						
		          </table>
		 </div>		
      </div>	
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>		  
   <div class="ghichu">   
		<xsl:call-template name="tkhaiFooter"/>
		<div><i><u><b>Ghi chú:</b></u> - TNDN: Thu nhập doanh nghiệp </i></div><br/>
	</div>
<div id="sigDiv"/>
</td>
</tr>
</table>	
      	</xsl:template>		
</xsl:stylesheet>